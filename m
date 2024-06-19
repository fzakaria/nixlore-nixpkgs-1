From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lix: various improvements to the packaging for release automation
Date: Wed, 19 Jun 2024 18:37:45 +0000
Message-ID: <318577.rc1646591390@nixpkgs.nixlore.dev>
In-Reply-To: <318577.rc1641579665@nixpkgs.nixlore.dev>
References: <318577@nixpkgs.nixlore.dev> <318577.rc1641579665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318577#discussion_r1646591390
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/doc/default.nix b/pkgs/tools/package-management/lix/doc/default.nix
> @@ -2,11 +2,12 @@
> [...]
> +  cargoLock ? null
>  }:
>  
>  rustPlatform.buildRustPackage {
>    pname = "lix-doc";
> -  sourceRoot = "${src.name}/lix-doc";
> -  inherit version src cargoHash;
> +  sourceRoot = "${src.name or src}/lix-doc";

i tried without a `or src` and it won't work because a path is not coerced to an attrset?
