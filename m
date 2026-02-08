From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-automounts: might cause orphaned mount units -> inhibiting switch generations
Date: Sun, 08 Feb 2026 02:44:46 +0000
Message-ID: <398523.c3865987768@nixpkgs.nixlore.dev>
In-Reply-To: <398523@nixpkgs.nixlore.dev>
References: <398523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398523#issuecomment-3865987768
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I just ran into this as well on 25.11, though not explicitly using automount. 

I had switched to a config with:
```
  fileSystems."/mnt/oath-backups" = {
    device = "borg@oath.${config.hostSpec.domain}:/volume1/backups";
    fsType = "sshfs";
    options = [
      "nodev"
      "noatime"
      "IdentityFile=/root/.ssh/id_borg"
      "Port=${config.hostSpec.networking.ports.tcp.ssh}"
    ];
  };
```

Then removed it shortly after, and switching now fails with:

```
restarting sysinit-reactivation.target
Error: Failed to get unit mnt-oath\x2dbackups.mount

Caused by:
    Unit mnt-oath\x2dbackups.mount not loaded.
```

I can't reboot any time soon to test if that fixes it.
