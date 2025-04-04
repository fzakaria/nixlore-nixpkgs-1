From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plymouth: plymouth-switch-root-initramfs run on stage2 systemd
Date: Fri, 04 Apr 2025 16:27:32 +0000
Message-ID: <395008.rc2029115531@nixpkgs.nixlore.dev>
In-Reply-To: <395008.patch.362e9c57a769@nixpkgs.nixlore.dev>
References: <395008@nixpkgs.nixlore.dev> <395008.patch.362e9c57a769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395008#discussion_r2029115531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -167,12 +167,22 @@ in
> [...]
> +    ];
>      systemd.services.systemd-ask-password-plymouth.wantedBy = [ "multi-user.target" ];
>      systemd.paths.systemd-ask-password-plymouth.wantedBy = [ "multi-user.target" ];
>  
>      # Prevent Plymouth taking over the screen during system updates.
>      systemd.services.plymouth-start.restartIfChanged = false;
>  
> +    systemd.shutdownRamfs.storePaths = [ "${plymouth}/libexec/plymouth/plymouthd-fd-escrow" ];

```suggestion
    # helper binary which is used to hold onto the pixel-displays fds until the end
    systemd.shutdownRamfs.storePaths = [ "${plymouth}/libexec/plymouth/plymouthd-fd-escrow" ];
```
I am very insecure about the other changes but I cherry-pick them into my system
