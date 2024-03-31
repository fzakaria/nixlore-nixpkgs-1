From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: add __structuredAttrs support to setup hooks
Date: Sun, 31 Mar 2024 19:44:01 +0000
Message-ID: <299622.rc1545791931@nixpkgs.nixlore.dev>
In-Reply-To: <299622.r1970397848@nixpkgs.nixlore.dev>
References: <299622@nixpkgs.nixlore.dev> <299622.r1970397848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299622#discussion_r1545791931
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
> @@ -178,10 +180,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    doCheck = false; # fails
>  
> -  passthru.updateScript = gitUpdater {
> -    url = "https://gitlab.kitware.com/cmake/cmake.git";
> -    rev-prefix = "v";
> -    ignoredVersions = "-"; # -rc1 and friends
> +  passthru = {
> +    tests = import ./test {

List the tests explicitly instead of creating a wall of code containing four inlined functions.
