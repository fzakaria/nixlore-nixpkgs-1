From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-automounts: might cause orphaned mount units -> inhibiting switch generations
Date: Tue, 10 Feb 2026 08:40:07 +0000
Message-ID: <398523.c3876172995@nixpkgs.nixlore.dev>
In-Reply-To: <398523@nixpkgs.nixlore.dev>
References: <398523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398523#issuecomment-3876172995
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@fidgetingbits](https://github.com/fidgetingbits) I just threw in a slightly tweaked variant of the config you pasted into my config and switched to it (minus the custom hostSpec parts), which of course would fail in my particular setup, but just to see what kind of systemd units were created. I ended up with a new `mount` unit, in which case I would not expect the error you got. Can you confirm on your machine if you are seeing an `automount` unit for that mountpoint?

I don't see an automount entry on the system that ran into the issue no. I'm not able to do follow up rebuild tests on that system atm. 

I did try to replicate it on another system with the same type of sshfs entry and disabling/removing it after, but so far I haven't been able to reproduce the _exact_ problem I had on that host.

That said, although not every time (tried rebuilding 5-6 times), and on the last instance of tweaking the entry and rebuilding I did ran into the error similar to what was mentioned [here](https://github.com/NixOS/nixpkgs/issues/398523#issuecomment-2814118087). In at least 1-2 of the 5-6 times I rebuilt the rebuild had failed to activate due to a separate remount bug[1]. But now I'm now in a scenario on this other box where during rebuild I get:

```
Error: Failed to open unit file /nix/store/f314pb23kzbq79f95l8id2apsr3ng34z-nixos-system-onyx-25.11.20260203.e576e3c/etc/systemd/system/mnt-moth\x2dbackups.mount

Caused by:
    No such file or directory (os error 2)
Error:
   0: Activation (test) failed
   1: Activating configuration (exit status Exited(1))

Location:
   src/commands.rs:544
```

And the current config entry is quite similar to the previous test:

```bash
  fileSystems."/mnt/moth-backups" = {
    device = "borg@moth.${config.hostSpec.domain}:/mnt/storage/";
    fsType = "sshfs";
    options = [
      "nodev"
      "noatime"
      "IdentityFile=/root/.ssh/id_ooze_borg"
      "Port=${toString config.hostSpec.networking.ports.tcp.ssh}"
    ];
  };
```

I had been experimenting with disabling it entirely, but also tweaking the path for the "IdentityFile" to just try to trigger remounts or anything. Those were the only two changes. 

Atm I see this as the existing mount file:

```bash
systemctl status mnt-moth\\x2dbackups.mount
❯ sc-status mnt-moth\\x2dbackups.mount
○ mnt-moth\x2dbackups.mount - /mnt/moth-backups
     Loaded: loaded (/etc/fstab; generated)
     Active: inactive (dead) since Tue 2026-02-10 16:00:40 CST; 6min ago
   Duration: 2.279s
 Invocation: 6aa81313066e49e8b6a2e5375686cfea
      Where: /mnt/moth-backups
       What: borg@foo:/mnt/storage/
       Docs: man:fstab(5)
             man:systemd-fstab-generator(8)
         IO: 112K read, 0B written
      Tasks: 1 (limit: 18740)
     Memory: 1.7M (peak: 4.4M)
        CPU: 29ms
     CGroup: /system.slice/mnt-moth\x2dbackups.mount
             └─13702 ssh -x -a -oClearAllForwardings=yes -oIdentityFile=/root/.ssh/id_ooze_borg -oPort=22 -2 borg@foo -s sftp

 2月 10 16:00:40 onyx systemd[1]: mnt-moth\x2dbackups.mount: Deactivated successfully.
 2月 10 16:00:40 onyx systemd[1]: mnt-moth\x2dbackups.mount: Unit process 13702 (ssh) remains running after unit stopped.
 2月 10 16:00:40 onyx systemd[1]: mnt-moth\x2dbackups.mount: Consumed 29ms CPU time, 4.4M memory peak, 112K read from disk, 3.3K incoming IP traffic, 3.9K outgoing IP traffic.
```

No automount entries:

```bash
❯ systemctl list-units --type=automount --all
Found existing alias for "systemctl list-units". You should use: "sc-list-units"
  UNIT LOAD ACTIVE SUB DESCRIPTION

0 loaded units listed.
To show all installed unit files use 'systemctl list-unit-files'.
```

One odd thing (to me) about that path not being found is `/nix/store/f314pb23kzbq79f95l8id2apsr3ng34z-nixos-system-onyx-25.11.20260203.e576e3c` I only added this block into my config today (20260210) which I'd expect would result in it trying to reference some path dated today. Not sure that's anything, but figured I'd throw it out there as it seemed odd.

[1] As noted above, I also occasionally ran into yet another error on reload when I changed the identitykey path, but didn't disable the mount entirely:

```bash
 2月 10 13:35:16 onyx systemd[1]: Mounting /mnt/moth-backups...
 2月 10 13:35:19 onyx systemd[1]: Mounted /mnt/moth-backups.
 2月 10 13:37:05 onyx systemd[1]: Reloading /mnt/moth-backups...
 2月 10 13:37:05 onyx mount[17132]: fuse: unknown option(s): `-o remount'
 2月 10 13:37:05 onyx systemd[1]: mnt-moth\x2dbackups.mount: Mount process exited, code=exited, >
 2月 10 13:37:05 onyx systemd[1]: Reload failed for /mnt/moth-backups.
 ```

I suspect that's unrelated to this orphaning problem and likely suited for a separate issue being raised, but again figured I'd note it.
