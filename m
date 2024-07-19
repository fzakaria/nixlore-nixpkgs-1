From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: handle some arguments correctly for genericBuild and melpaBuild
Date: Fri, 19 Jul 2024 15:08:04 +0000
Message-ID: <328453.rc1684521531@nixpkgs.nixlore.dev>
In-Reply-To: <328453.patch.54d71f7a9c5d@nixpkgs.nixlore.dev>
References: <328453@nixpkgs.nixlore.dev> <328453.patch.54d71f7a9c5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328453#discussion_r1684521531
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/generic.nix b/pkgs/applications/editors/emacs/build-support/generic.nix
> @@ -4,7 +4,8 @@
>  
>  let
>    inherit (lib) optionalAttrs getLib;
> -  handledArgs = [ "buildInputs" "packageRequires" "meta" ];
> +  handledArgs = [ "buildInputs" "packageRequires" "propagatedUserEnvPkgs" "meta" ]
> +    ++ lib.optionals (emacs.withNativeCompilation or false) [ "nativeBuildInputs" "postInstall" ];

a bit ugly
