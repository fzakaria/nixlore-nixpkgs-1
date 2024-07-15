From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.free-proxy: correct src and dependencies
Date: Mon, 15 Jul 2024 15:00:12 +0000
Message-ID: <327014.rc1677975531@nixpkgs.nixlore.dev>
In-Reply-To: <327014.patch.b8c330e598b2@nixpkgs.nixlore.dev>
References: <327014@nixpkgs.nixlore.dev> <327014.patch.b8c330e598b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327014#discussion_r1677975531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/free-proxy/default.nix b/pkgs/development/python-modules/free-proxy/default.nix
> @@ -12,16 +13,16 @@ buildPythonPackage rec {
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "jundymerk";
> -    repo = "free-proxy";
> -    rev = "refs/tags/v${version}";
> -    hash = "sha256-1hTOMbsL1089/yPZbAIs5OgjtEzCBlFv2hGi+u4hV/k=";
> +  src = fetchurl {
> +    # using fetchurl to avoid failed to find mirror error using fetchFromGitHub.

I don't understand. This is either a general fetchFromGitHub issue which doesn't warant using fetchgit here or something specific to this package. Can you explain this in a bit more detail?
