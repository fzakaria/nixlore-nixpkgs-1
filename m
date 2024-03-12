From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/binfmt: fix race condition between systemd-tmpfiles and systemd-binfmt
Date: Tue, 12 Mar 2024 20:05:28 +0000
Message-ID: <295370.rc1522049624@nixpkgs.nixlore.dev>
In-Reply-To: <295370.rc1521865534@nixpkgs.nixlore.dev>
References: <295370@nixpkgs.nixlore.dev> <295370.rc1521865534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295370#discussion_r1522049624
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
> @@ -331,6 +331,7 @@ in {
>            "proc-sys-fs-binfmt_misc.mount"
>            "systemd-binfmt.service"
>          ];
> +        services.systemd-binfmt.after = [ "systemd-tmpfiles-setup.service" "systemd-tmpfiles-resetup.service" ];

No. It's a separate transaction started by stc
