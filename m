From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add support for soft-reboot
Date: Wed, 08 May 2024 20:42:57 +0000
Message-ID: <309911.rc1594607260@nixpkgs.nixlore.dev>
In-Reply-To: <309911.rc1594458178@nixpkgs.nixlore.dev>
References: <309911@nixpkgs.nixlore.dev> <309911.rc1594458178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309911#discussion_r1594607260
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -695,6 +697,20 @@ in
> [...]
>        };
>      };
> +
> +    # make sure /run/next-system isn't garbage collected before the next boot
> +    systemd.tmpfiles.rules = [ "L+ /nix/var/nix/gcroots/next-system - - - - /run/next-system" ];
> +
> +    # if /run/next-system exists, activate it before  rebooting
> +    systemd.services.systemd-soft-reboot-activate-next-system = {

I copied the ordering from prepare-kexec. I'm pretty confident this is right.


Using ExecStartPre= It would complain  about it not being able to connect to the journald.

```
May 07 21:11:02 utm (activate)[6377]: systemd-soft-reboot.service: Failed to connect stdout to the journal socket, ignoring: Connection refused
```

soft-reboot.target causes systemd-journald.service to exit before it is reached (has a Conflicts on it) to make sure logs are properly flushed before the switch is made. I think that's what causing this.
