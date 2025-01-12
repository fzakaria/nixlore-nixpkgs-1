From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-cim: unbreak
Date: Sun, 12 Jan 2025 00:01:24 +0000
Message-ID: <372000.rc1912313615@nixpkgs.nixlore.dev>
In-Reply-To: <372000.rc1912313118@nixpkgs.nixlore.dev>
References: <372000@nixpkgs.nixlore.dev> <372000.rc1912313118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372000#discussion_r1912313615
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnu-cim/package.nix b/pkgs/by-name/gn/gnu-cim/package.nix
> @@ -29,7 +29,18 @@ stdenv.mkDerivation rec {
> [...]
> +    [
> +      "-Wno-error=implicit-function-declaration"
> +      "-Wno-error=implicit-int"
> +      "-Wno-error=return-mismatch"
> +      "-Wno-error=incompatible-pointer-types"
> +    ]
> +    ++ lib.optionals stdenv.cc.isClang [
> +      "-Wno-return-type"

`nix-build -E "with import ./. {}; pkgs.gnu-cim.override{ stdenv = pkgs.clangStdenv; }"`
