From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: build from source
Date: Wed, 31 Jul 2024 17:47:28 +0000
Message-ID: <327592.rc1698885736@nixpkgs.nixlore.dev>
In-Reply-To: <327592.rc1697992117@nixpkgs.nixlore.dev>
References: <327592@nixpkgs.nixlore.dev> <327592.rc1697992117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327592#discussion_r1698885736
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -20,27 +19,44 @@
>    xorg,
>  }:
>  
> -stdenvNoCC.mkDerivation (finalAttrs: {

finalAttrs is calculated after all the overrides. Currently, version/src are used in installPhase and postInstall. With let/rec, you have to override version, src, installPhase, postInstall, and maybe meta, with finalAttrs you only have to override version/src
