From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abcl: fix visibility of CLASSPATH
Date: Sun, 23 Jun 2024 15:53:49 +0000
Message-ID: <321645.rc1650109881@nixpkgs.nixlore.dev>
In-Reply-To: <321645.rc1649537135@nixpkgs.nixlore.dev>
References: <321645@nixpkgs.nixlore.dev> <321645.rc1649537135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321645#discussion_r1650109881
X-GitHub-Login: hraban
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

neat trick!
