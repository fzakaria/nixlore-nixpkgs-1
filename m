From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: fix dotnet executables in darwin sandbox
Date: Fri, 23 Feb 2024 15:03:51 +0000
Message-ID: <290684.rc1500795175@nixpkgs.nixlore.dev>
In-Reply-To: <290684.rc1499946550@nixpkgs.nixlore.dev>
References: <290684@nixpkgs.nixlore.dev> <290684.rc1499946550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290684#discussion_r1500795175
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -46,30 +50,57 @@ let
>      nugetDeps = packages;
>    } else null;
>  
> +  _icu = if stdenv.isDarwin then darwin.ICU else icu;

I can get it to load `icu` if I make a shim package with a `libicucore.A.dylib` symlink to `libicuuc.dylib`.

However, it fails like:

```
dyld[96379]: dlsym(0x82baaca0, "u_charsToUChars")
dyld[96379]:      dlsym("u_charsToUChars") => NULL
dyld[96379]: dlerror()dyld[96379]:  => 'dlsym(0x82baaca0, u_charsToUChars): symbol not found'
Cannot get symbol u_charsToUChars from libicuuc
Error: dlsym(0x82baaca0, u_charsToUChars): symbol not found
/nix/store/zf8hff9bnlfix7l7gjsnv3jc22lxzzxx-stdenv-darwin/setup: line 1591: 96379 Abort trap: 6           DYLD_PRINT_LIBRARIES=1 DYLD_PRINT_APIS=1 $out/dotnet
```

The symbols in `libicuuc.dylib` have a version suffix, so `_u_charsToUChars_73` in this case, and the pal shim doesn't append that on darwin.

If we renamed the symbols, we'd probably also have to deal with this assumption that it makes:

```
    // in OSX all ICU APIs exist in the same library libicucore.A.dylib
    libicui18n = libicuuc;
```
