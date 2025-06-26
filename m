From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tk-9_0: Fix missing symlink
Date: Thu, 26 Jun 2025 17:37:10 +0000
Message-ID: <405678.rc2169564538@nixpkgs.nixlore.dev>
In-Reply-To: <405678.patch.6ef7a900e256@nixpkgs.nixlore.dev>
References: <405678@nixpkgs.nixlore.dev> <405678.patch.6ef7a900e256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405678#discussion_r2169564538
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tk/generic.nix b/pkgs/development/libraries/tk/generic.nix
> @@ -38,10 +38,16 @@ tcl.mkTclDerivation {
>    '';
>  
>    postInstall =
> +    let
> +      # From version 9, the tcl version is included in the lib filename
> +      libtclstring =
> +        if (lib.versionAtLeast tcl.version "9.0") then "tcl${lib.versions.major tcl.version}" else "";

```suggestion
        lib.optionalString (lib.versionAtLeast tcl.version "9.0") "tcl${lib.versions.major tcl.version}";
```
