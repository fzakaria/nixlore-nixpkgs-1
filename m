From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rush: add maintainer and fix warning
Date: Sun, 06 Apr 2025 21:20:37 +0000
Message-ID: <393406.rc2030274613@nixpkgs.nixlore.dev>
In-Reply-To: <393406.rc2016181849@nixpkgs.nixlore.dev>
References: <393406@nixpkgs.nixlore.dev> <393406.rc2016181849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393406#discussion_r2030274613
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rush/package.nix b/pkgs/by-name/ru/rush/package.nix
> @@ -25,7 +25,8 @@ stdenv.mkDerivation rec {
>  
>    doCheck = true;
>  
> -  meta = {
> +  meta = with lib; {

See #371862 for the background for this suggestion. We want to **remove** `with lib`, not add it.
