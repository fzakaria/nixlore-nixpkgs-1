From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.free-proxy: correct src and dependencies
Date: Mon, 15 Jul 2024 16:17:44 +0000
Message-ID: <327014.rc1678090982@nixpkgs.nixlore.dev>
In-Reply-To: <327014.rc1677975531@nixpkgs.nixlore.dev>
References: <327014@nixpkgs.nixlore.dev> <327014.rc1677975531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327014#discussion_r1678090982
X-GitHub-Login: Tochiaha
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

Thank you. You are right it has nothing to do with `fetchFromGitHub`.
