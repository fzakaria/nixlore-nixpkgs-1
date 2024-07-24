From: "Pizmovc" <Pizmovc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argc: 1.14.0 -> 1.19.0
Date: Wed, 24 Jul 2024 06:16:21 +0000
Message-ID: <324665.rc1689196039@nixpkgs.nixlore.dev>
In-Reply-To: <324665.rc1688615812@nixpkgs.nixlore.dev>
References: <324665@nixpkgs.nixlore.dev> <324665.rc1688615812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324665#discussion_r1689196039
X-GitHub-Login: Pizmovc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argc/package.nix b/pkgs/by-name/ar/argc/package.nix
> @@ -37,6 +38,11 @@ rustPlatform.buildRustPackage rec {
>  
>    disallowedReferences = lib.optional (!canExecuteHost) buildPackages.argc;
>  
> +  buildInputs = [ pkgs.glibcLocales ];
> +
> +  LANG = "en_US.UTF-8";
> +  LOCALE_ARCHIVE = "${pkgs.glibcLocales}/lib/locale/locale-archive";

Also fixed in 8d9fa3c75d4c
