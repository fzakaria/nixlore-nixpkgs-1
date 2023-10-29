From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] stdenv and base packages: fix with __structuredAttrs enabled
Date: Sun, 29 Oct 2023 09:58:33 +0000
Message-ID: <263773.rc1375405207@nixpkgs.nixlore.dev>
In-Reply-To: <263773.rc1375257004@nixpkgs.nixlore.dev>
References: <263773@nixpkgs.nixlore.dev> <263773.rc1375257004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263773#discussion_r1375405207
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
> @@ -54,14 +54,14 @@ stdenv.mkDerivation (finalAttrs: {
>      # with LD_LIBRARY_PATH environment variable.
>      (substituteAll {
>        src = ./absolute_shlib_path.patch;
> -      inherit nixStoreDir;
> +      env = { inherit nixStoreDir; };

Thanks missed that one while rebasing!
