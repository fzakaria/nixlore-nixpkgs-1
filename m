From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/binfmt: Add support for using statically-linked QEMU (continuation of #160802)
Date: Thu, 20 Jun 2024 14:54:25 +0000
Message-ID: <300070.rc1647720868@nixpkgs.nixlore.dev>
In-Reply-To: <300070.patch.d01bb6a1f7b8@nixpkgs.nixlore.dev>
References: <300070@nixpkgs.nixlore.dev> <300070.patch.d01bb6a1f7b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300070#discussion_r1647720868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -254,7 +254,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    # Add a ‘qemu-kvm’ wrapper for compatibility/convenience.
>    postInstall = lib.optionalString (!toolsOnly) ''

Could we make this depend on an option we have? I think that would be nicer, to not accidentally drop it in some update.
