From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julec: init at 0.1.3
Date: Fri, 07 Feb 2025 22:34:38 +0000
Message-ID: <379891.rc1947281050@nixpkgs.nixlore.dev>
In-Reply-To: <379891.r2602991211@nixpkgs.nixlore.dev>
References: <379891@nixpkgs.nixlore.dev> <379891.r2602991211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379891#discussion_r1947281050
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/julec/package.nix b/pkgs/build-support/julec/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    else if stdenv.hostPlatform.system == "x86_64-darwin" then
> +      "darwin-amd64.cpp"
> +    else if stdenv.hostPlatform.system == "aarch64-darwin" then
> +      "darwin-arm64.cpp"
> +    else
> +      abort "Unsupported platform: ${stdenv.hostPlatform.system}";
> +in
> +stdenv.mkDerivation rec {

use finalAttrs pattern
