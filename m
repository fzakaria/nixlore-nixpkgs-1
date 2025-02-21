From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.1.10 -> 2.2.1
Date: Fri, 21 Feb 2025 21:06:06 +0000
Message-ID: <383596.rc1966168261@nixpkgs.nixlore.dev>
In-Reply-To: <383596.patch.fb72a061a5b5@nixpkgs.nixlore.dev>
References: <383596@nixpkgs.nixlore.dev> <383596.patch.fb72a061a5b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383596#discussion_r1966168261
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -46,6 +48,8 @@ rustPlatform.buildRustPackage rec {
>      cmake
>      # required by deno_kv crate
>      protobuf
> +    # required by libsqlite3-sys
> +    sqlite.dev

This should go to `buildInputs`. `nativeBuildInputs` is for executables required during the build phase
