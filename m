From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx: add linux support, clean up
Date: Wed, 09 Jul 2025 22:16:48 +0000
Message-ID: <423575.rc2196096074@nixpkgs.nixlore.dev>
In-Reply-To: <423575.patch.a24d6f385911@nixpkgs.nixlore.dev>
References: <423575@nixpkgs.nixlore.dev> <423575.patch.a24d6f385911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423575#discussion_r2196096074
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
> @@ -72,49 +66,69 @@ let
> [...]
>      ];
>  
> -    buildInputs = [
> -      apple-sdk_14
> -      fmt_10
> -      gguf-tools
> -      nanobind
> -      nlohmann_json

`gguf-tools` is just a source directory, it does nothing in buildInputs.

`nlohmann_json` and `fmt_10` are actual packages and they *could* do something, but upstream doesn't support using our own prebuilt stuff.
This is why we provide `FETCHCONTENT_SOURCE_DIR_` above.
