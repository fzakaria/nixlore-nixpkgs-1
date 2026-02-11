From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-automounts: might cause orphaned mount units -> inhibiting switch generations
Date: Wed, 11 Feb 2026 21:58:30 +0000
Message-ID: <398523.c3887445612@nixpkgs.nixlore.dev>
In-Reply-To: <398523@nixpkgs.nixlore.dev>
References: <398523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398523#issuecomment-3887445612
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fidgetingbits Alright, I've done some more experimentation and I don't exactly have answers yet, but I do have more questions :P

> ```
> systemctl status mnt-moth\\x2dbackups.mount
> ❯ sc-status mnt-moth\\x2dbackups.mount
> ○ mnt-moth\x2dbackups.mount - /mnt/moth-backups
>      Loaded: loaded (/etc/fstab; generated)
>      Active: inactive (dead) since Tue 2026-02-10 16:00:40 CST; 6min ago
>    Duration: 2.279s
>  Invocation: 6aa81313066e49e8b6a2e5375686cfea
>       Where: /mnt/moth-backups
>        What: borg@foo:/mnt/storage/
>        Docs: man:fstab(5)
>              man:systemd-fstab-generator(8)
>          IO: 112K read, 0B written
>       Tasks: 1 (limit: 18740)
>      Memory: 1.7M (peak: 4.4M)
>         CPU: 29ms
>      CGroup: /system.slice/mnt-moth\x2dbackups.mount
>              └─13702 ssh -x -a -oClearAllForwardings=yes -oIdentityFile=/root/.ssh/id_ooze_borg -oPort=22 -2 borg@foo -s sftp
> 
>  2月 10 16:00:40 onyx systemd[1]: mnt-moth\x2dbackups.mount: Deactivated successfully.
>  2月 10 16:00:40 onyx systemd[1]: mnt-moth\x2dbackups.mount: Unit process 13702 (ssh) remains running after unit stopped.
>  2月 10 16:00:40 onyx systemd[1]: mnt-moth\x2dbackups.mount: Consumed 29ms CPU time, 4.4M memory peak, 112K read from disk, 3.3K incoming IP traffic, 3.9K outgoing IP traffic.
> ```

This state is interesting. It appears to happen when an `sshfs` is unmounted but unable to kill its `ssh` process for some reason; I was able to replicate this by bringing the network down before manually doing `systemctl stop mnt-moth\\x2dbackups.mount`. I have not been able to use this state to trigger any of the bad `switch-to-configuration` behavior you're talking about though. Even in this state, everything seems to work as expected.

> [1] As noted above, I also occasionally ran into yet another error on reload when I changed the identitykey path, but didn't disable the mount entirely:
> 
> ```
>  2月 10 13:35:16 onyx systemd[1]: Mounting /mnt/moth-backups...
>  2月 10 13:35:19 onyx systemd[1]: Mounted /mnt/moth-backups.
>  2月 10 13:37:05 onyx systemd[1]: Reloading /mnt/moth-backups...
>  2月 10 13:37:05 onyx mount[17132]: fuse: unknown option(s): `-o remount'
>  2月 10 13:37:05 onyx systemd[1]: mnt-moth\x2dbackups.mount: Mount process exited, code=exited, >
>  2月 10 13:37:05 onyx systemd[1]: Reload failed for /mnt/moth-backups.
> ```
> 
> I suspect that's unrelated to this orphaning problem and likely suited for a separate issue being raised, but again figured I'd note it.

This is definitely not our bug; if you change the options of a file system and `systemctl reload` the unit (which is what `switch-to-configuration` does for file systems that just changed their `options`), systemd tries to remount it with the new options (which is a special operation distinct from unmounting and mounting it again). For some reason, the fuse mount is failing to remount.

@fidgetingbits To be clear, the issue you're having clearly has nothing to do with automounts, so I think you can ignore anything about those. But it's still very unclear to me what steps I could do to produce your problem.
