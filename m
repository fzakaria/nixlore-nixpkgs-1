From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gepetto-viewer: init at 5.1.0
Date: Tue, 10 Sep 2024 15:19:54 +0000
Message-ID: <324018.rc1752188576@nixpkgs.nixlore.dev>
In-Reply-To: <324018@nixpkgs.nixlore.dev>
References: <324018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324018#discussion_r1752188576
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gepetto-viewer/default.nix b/pkgs/development/python-modules/gepetto-viewer/default.nix
> @@ -9,65 +9,83 @@
> [...]
> +    preFixup = lib.optionalString stdenv.isDarwin "export LC_ALL=C";
>  
> -  # wrapQtAppsHook uses isMachO, which fails to detect binaries without this
> -  # ref. https://github.com/NixOS/nixpkgs/pull/138334
> -  preFixup = lib.optionalString stdenv.isDarwin "export LC_ALL=C";
> +    passthru.withPlugins =
> +      plugins:
> +      stdenv.mkDerivation {

Why not use runCommand?
