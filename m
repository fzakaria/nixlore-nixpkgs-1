From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/binfmt: Add option to use static emulators when available
Date: Sat, 17 Aug 2024 12:02:10 +0000
Message-ID: <334859.rc1720766533@nixpkgs.nixlore.dev>
In-Reply-To: <334859.rc1719696688@nixpkgs.nixlore.dev>
References: <334859@nixpkgs.nixlore.dev> <334859.rc1719696688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334859#discussion_r1720766533
X-GitHub-Login: jcaesar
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

I thought I might get asked extra questions if I removed this. ;) Removed.

(Doing so does increase the necessary download/disk size for only enabling one/a handful of targets. If that's a concern, I could split outputs per architecture for qemu-user (and make the main `out`put a bunch of symlinks).)
