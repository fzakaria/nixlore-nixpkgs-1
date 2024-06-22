From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abcl: fix visibility of CLASSPATH
Date: Sat, 22 Jun 2024 02:46:54 +0000
Message-ID: <321645.rc1649537135@nixpkgs.nixlore.dev>
In-Reply-To: <321645.patch.993ce594b52b@nixpkgs.nixlore.dev>
References: <321645@nixpkgs.nixlore.dev> <321645.patch.993ce594b52b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321645#discussion_r1649537135
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/abcl/default.nix b/pkgs/development/compilers/abcl/default.nix
> @@ -36,31 +37,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    makeWrapper ${jre}/bin/java $out/bin/abcl \
> -      --add-flags "-classpath $out/lib/abcl/\*" \
> -      ${lib.optionalString (lib.versionAtLeast jre.version "17")
> -        # Fix for https://github.com/armedbear/abcl/issues/484
> -        "--add-flags --add-opens=java.base/java.util.jar=ALL-UNNAMED \\"
> -      }
> -      --add-flags org.armedbear.lisp.Main
> +    cp abcl $out/bin

```suggestion
    install -Dm444 abcl -t $out/bin
```
and then you won't need to change the `mkdir` line
