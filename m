From: "Pizmovc" <Pizmovc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argc: 1.14.0 -> 1.19.0
Date: Fri, 26 Jul 2024 20:01:33 +0000
Message-ID: <324665.rc1693528855@nixpkgs.nixlore.dev>
In-Reply-To: <324665.rc1693510467@nixpkgs.nixlore.dev>
References: <324665@nixpkgs.nixlore.dev> <324665.rc1693510467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324665#discussion_r1693528855
X-GitHub-Login: Pizmovc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argc/package.nix b/pkgs/by-name/ar/argc/package.nix
> @@ -37,6 +38,13 @@ rustPlatform.buildRustPackage rec {
> [...]
>    disallowedReferences = lib.optional (!canExecuteHost) buildPackages.argc;
>  
> +  env = {
> +    LANG = "C.UTF-8";
> +    LOCALE_ARCHIVE = lib.optionalString (
> +      glibcLocales != null
> +    ) "${glibcLocales}/lib/locale/locale-archive";
> +  };

Yeah, good point. Implemented in ac93a0467d7a9b85d62fd10e838ad362ec458c83.
