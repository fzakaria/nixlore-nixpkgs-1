From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tytools: 0.9.8 -> 0.9.9
Date: Wed, 05 Mar 2025 11:16:54 +0000
Message-ID: <385393.rc1981195661@nixpkgs.nixlore.dev>
In-Reply-To: <385393.patch.c14ca4ae7f94@nixpkgs.nixlore.dev>
References: <385393@nixpkgs.nixlore.dev> <385393.patch.c14ca4ae7f94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385393#discussion_r1981195661
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/tytools/default.nix b/pkgs/development/embedded/tytools/default.nix
> @@ -5,34 +5,58 @@
> [...]
> +    runHook prebuild
> +
> +    ./bootstrap.sh
> +    ./felix -p Fast tyuploader
> +    ./felix -p Fast tycmd
> +    ./felix -p Fast tycommander
> +
> +    runHook postbuild

```suggestion
    runHook preBuild

    ./bootstrap.sh
    ./felix -p Fast tyuploader
    ./felix -p Fast tycmd
    ./felix -p Fast tycommander

    runHook postBuild
```
