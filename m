From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] linuxPackages: use pname and version instead of name
Date: Mon, 27 Jan 2025 14:03:57 +0000
Message-ID: <365953.rc1930581801@nixpkgs.nixlore.dev>
In-Reply-To: <365953.rc1920138249@nixpkgs.nixlore.dev>
References: <365953@nixpkgs.nixlore.dev> <365953.rc1920138249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365953#discussion_r1930581801
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/broadcom-sta/default.nix b/pkgs/os-specific/linux/broadcom-sta/default.nix
> @@ -55,7 +55,8 @@ let
>    ];
>  in
>  stdenv.mkDerivation {
> -  name = "broadcom-sta-${version}-${kernel.version}";

The only major downside of this approach could be if someone wants to use `finalAttrs.version` for src.rev/src.tag.

If we had a kernel-specific mkDerivation, we could maybe store a `moduleVersion` and `kernelVersion` in `finalAttrs` though.
