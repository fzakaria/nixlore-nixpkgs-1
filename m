From: "matt1432" <matt1432@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: patch test needspkgmod.d
Date: Mon, 28 Oct 2024 01:32:44 +0000
Message-ID: <351090.rc1818266125@nixpkgs.nixlore.dev>
In-Reply-To: <351090.patch.2f2926f59389@nixpkgs.nixlore.dev>
References: <351090@nixpkgs.nixlore.dev> <351090.patch.2f2926f59389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351090#discussion_r1818266125
X-GitHub-Login: matt1432
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmd/generic.nix b/pkgs/by-name/dm/dmd/generic.nix
> @@ -105,6 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
>    '' + lib.optionalString (lib.versionAtLeast version "2.089.0" && lib.versionOlder version "2.092.2") ''
>      rm dmd/compiler/test/dshell/test6952.d
>    '' + lib.optionalString (lib.versionAtLeast version "2.092.2") ''
> +    rm dmd/compiler/test/fail_compilation/needspkgmod.d

```suggestion
    substituteInPlace dmd/compiler/test/fail_compilation/needspkgmod.d --replace-fail 'REQUIRED_ARGS: -Icompilable' 'REQUIRED_ARGS: -Icompilable -L--no-demangle'
```

I've tested the changes from this commit: https://github.com/dlang/dmd/pull/16833 and they worked.

I think it would be more appropriate to edit the test instead of removing it.
