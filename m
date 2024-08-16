From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/binfmt: Add option to use static emulators when available
Date: Fri, 16 Aug 2024 11:03:12 +0000
Message-ID: <334859.rc1719696688@nixpkgs.nixlore.dev>
In-Reply-To: <334859.patch.b8c1ef98e466@nixpkgs.nixlore.dev>
References: <334859@nixpkgs.nixlore.dev> <334859.patch.b8c1ef98e466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334859#discussion_r1719696688
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -261,23 +261,7 @@ let
> [...]
> -              jackSupport = false;
> -              smbdSupport = false;
> -              seccompSupport = false;
> -              tpmSupport = false;
> -              capstoneSupport = false;
> -              enableDocs = false;
> +            qemu-user = pkgs.qemu-user.override {
>                hostCpuTargets = [ "${final.qemuArch}-linux-user" ];

Do we want to keep this?  If we just used normal pkgs.qemu-user, we'd just need one Hydra-built binary for emulating any Linux platform.
