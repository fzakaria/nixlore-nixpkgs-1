From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmars: init at 0.9.4
Date: Sat, 09 Nov 2024 22:50:19 +0000
Message-ID: <347177.rc1835540595@nixpkgs.nixlore.dev>
In-Reply-To: <347177.rc1835533445@nixpkgs.nixlore.dev>
References: <347177@nixpkgs.nixlore.dev> <347177.rc1835533445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347177#discussion_r1835540595
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pm/pmars/package.nix b/pkgs/by-name/pm/pmars/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +  src = fetchzip {
> +    url = "http://www.koth.org/pmars/pmars-${finalAttrs.version}.zip";
> +    hash = "sha256-68zsH9HWWp13pozjMajayS/VhY8iTosUp1CvcAmj/dE=";
> +  };
> +
> +  patches = [
> +    # redefinition of 'round' as different kind of symbol

Yes, the error happens specifically under Clang because it's more strict about the re-use of the generic `round` name than GCC:

```
Compiling disasm.o
In file included from disasm.c:26:
sim.h:92:12: warning: built-in function 'round' declared as non-function [-Wbuiltin-declaration-mismatch]
   92 | extern int round;
      |            ^~~~~
```

vs

```
Compiling disasm.o
[warnings]
In file included from disasm.c:26:
./sim.h:92:12: error: redefinition of 'round' as different kind of symbol
   92 | extern int round;
      |            ^
```

How about:

```suggestion
    # Error under Clang due to global "round" variable: redefinition of 'round' as different kind of symbol
```

?
