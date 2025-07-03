From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresqlPackages: fix update scripts with PG versioning scheme
Date: Thu, 03 Jul 2025 18:01:51 +0000
Message-ID: <422133.rc2183427807@nixpkgs.nixlore.dev>
In-Reply-To: <422133.patch.ca232376ae70@nixpkgs.nixlore.dev>
References: <422133@nixpkgs.nixlore.dev> <422133.patch.ca232376ae70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422133#discussion_r2183427807
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/psqlodbc/package.nix b/pkgs/by-name/ps/psqlodbc/package.nix
> @@ -1,27 +1,29 @@
> [...]
> -  version = "${builtins.replaceStrings [ "_" ] [ "." ] (lib.strings.removePrefix "REL-" src.tag)}";
> +  version = "17.00.0002";
>  
>    src = fetchFromGitHub {
>      owner = "postgresql-interfaces";
>      repo = "psqlodbc";
> -    tag = "REL-17_00_0002";
> +    tag = "REL-${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";

```suggestion
    tag = "REL-${replaceDotsWithUnderscores finalAttrs.version}";
```
