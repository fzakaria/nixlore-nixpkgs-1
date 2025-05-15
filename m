From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit: use bashInteractive instead of which
Date: Thu, 15 May 2025 14:50:25 +0000
Message-ID: <407372.rc2091376530@nixpkgs.nixlore.dev>
In-Reply-To: <407372.patch.b5d5f0b7a7c2@nixpkgs.nixlore.dev>
References: <407372@nixpkgs.nixlore.dev> <407372.patch.b5d5f0b7a7c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407372#discussion_r2091376530
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cockpit/package.nix b/pkgs/by-name/co/cockpit/package.nix
> @@ -99,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
>        --replace-fail 'const char *cockpit_config_dirs[] = { PACKAGE_SYSCONF_DIR' 'const char *cockpit_config_dirs[] = { "/etc"'
>  
>      substituteInPlace src/**/*.c \
> -      --replace '"/bin/sh"' "\"$(which sh)\""
> +      --replace-quiet "'/bin/sh" "'${bashInteractive}/bin/sh"

```suggestion
      --replace-quiet "'/bin/sh" "'${lib.getExe bashInteractive}"
```
