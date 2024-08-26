From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtz: 0.5.3 -> 0.7.0
Date: Mon, 26 Aug 2024 14:09:20 +0000
Message-ID: <337471.rc1731307647@nixpkgs.nixlore.dev>
In-Reply-To: <337471.rc1731279891@nixpkgs.nixlore.dev>
References: <337471@nixpkgs.nixlore.dev> <337471.rc1731279891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337471#discussion_r1731307647
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rtz/default.nix b/pkgs/tools/misc/rtz/default.nix
> @@ -27,6 +27,12 @@ rustPlatform.buildRustPackage rec {
>      };
>    };
>  
> +  patches = [

From what I understand, using `cargoPatches` would be required if the patched `Cargo.lock` was used as a source for nixpkgs dependency vendoring. Here we have to provide an explicit `cargoLock` anyway because there is a git dependency that needs to be checked, so the regular `patches` works fine.
