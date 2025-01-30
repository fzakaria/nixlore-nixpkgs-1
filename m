From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slippy: useFetchCargoVendor
Date: Thu, 30 Jan 2025 14:22:52 +0000
Message-ID: <377987.rc1935697790@nixpkgs.nixlore.dev>
In-Reply-To: <377987.patch.570c94b14f95@nixpkgs.nixlore.dev>
References: <377987@nixpkgs.nixlore.dev> <377987.patch.570c94b14f95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377987#discussion_r1935697790
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slippy/package.nix b/pkgs/by-name/sl/slippy/package.nix
> @@ -21,28 +21,8 @@ rustPlatform.buildRustPackage rec {
> [...]
> -      jq 'del(.files."README.md") | del(.files."Readme.md")' \
> -        .cargo-checksum.json -c \
> -        | sponge .cargo-checksum.json
> -
> -      popd
> -    '';
> -  };
> +  useFetchCargoVendor = true;

in this case the jq input is unessesary ...
