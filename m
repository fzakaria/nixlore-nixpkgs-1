From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: add __structuredAttrs support to setup hooks
Date: Thu, 28 Mar 2024 23:23:23 +0000
Message-ID: <299622.rc1543836334@nixpkgs.nixlore.dev>
In-Reply-To: <299622.rc1543834029@nixpkgs.nixlore.dev>
References: <299622@nixpkgs.nixlore.dev> <299622.rc1543834029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299622#discussion_r1543836334
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
> @@ -178,10 +181,51 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  passthru.updateScript = gitUpdater {
> -    url = "https://gitlab.kitware.com/cmake/cmake.git";
> -    rev-prefix = "v";
> -    ignoredVersions = "-"; # -rc1 and friends
> +  passthru = {
> +    tests =
> +      let
> +        shellcheckBashSourceFile =

The tests are merely shell-checking? Why?

In the worst hypothesis this files will never need a change before Cmake 4.
