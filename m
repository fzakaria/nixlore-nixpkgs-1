From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lix: various improvements to the packaging for release automation
Date: Sat, 15 Jun 2024 23:41:00 +0000
Message-ID: <318577.rc1641579665@nixpkgs.nixlore.dev>
In-Reply-To: <318577.patch.f6c8f4adf676@nixpkgs.nixlore.dev>
References: <318577@nixpkgs.nixlore.dev> <318577.patch.f6c8f4adf676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318577#discussion_r1641579665
X-GitHub-Login: lf-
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

hm, that's in the case of src = a path? how does this work by default? i would believe it works tho.
