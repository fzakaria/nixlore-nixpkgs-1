From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gn: modernize; add marcin-serwin and emilylange to maintainers; 0-unstable-2025-04-28 -> 0-unstable-2025-06-19
Date: Wed, 06 Aug 2025 18:23:54 +0000
Message-ID: <419337.rc2257949852@nixpkgs.nixlore.dev>
In-Reply-To: <419337.patch.28cefc6266c4@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev> <419337.patch.28cefc6266c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337#discussion_r2257949852
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
> @@ -50,9 +42,22 @@ stdenv.mkDerivation {
> [...]
> +    export revShort=`cat .nix-files/REV_SHORT`
> +    export revNum=`cat .nix-files/REV_NUM`
> +    cat > out/last_commit_position.h << EOF
> +    #ifndef OUT_LAST_COMMIT_POSITION_H_
> +    #define OUT_LAST_COMMIT_POSITION_H_
> +
> +    #define LAST_COMMIT_POSITION_NUM $revNum
> +    #define LAST_COMMIT_POSITION "$revNum ($revShort)"

Nit: I am slightly tripped by the fact that `` ` `` is used for command substitution here. It's not like it changes the result. But rather I feel like this a pattern that becomes ugly fast. Consider using `$()` instead. But I won't block on this.

Still, for completeness’ sake, this could also be
```diff
diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
index 366358ad2e79..8b077909c83e 100644
--- a/pkgs/by-name/gn/gn/package.nix
+++ b/pkgs/by-name/gn/gn/package.nix
@@ -47,8 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
   configurePhase = ''
     runHook preConfigure
     python build/gen.py --no-last-commit-position
-    export revShort=`cat .nix-files/REV_SHORT`
-    export revNum=`cat .nix-files/REV_NUM`
+    export revShort=$(<.nix-files/REV_SHORT)
+    export revNum=$(<.nix-files/REV_NUM)
     cat > out/last_commit_position.h << EOF
     #ifndef OUT_LAST_COMMIT_POSITION_H_
     #define OUT_LAST_COMMIT_POSITION_H_
```
or even
```diff
diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
index 366358ad2e79..545d0fc21d0e 100644
--- a/pkgs/by-name/gn/gn/package.nix
+++ b/pkgs/by-name/gn/gn/package.nix
@@ -47,14 +47,12 @@ stdenv.mkDerivation (finalAttrs: {
   configurePhase = ''
     runHook preConfigure
     python build/gen.py --no-last-commit-position
-    export revShort=`cat .nix-files/REV_SHORT`
-    export revNum=`cat .nix-files/REV_NUM`
     cat > out/last_commit_position.h << EOF
     #ifndef OUT_LAST_COMMIT_POSITION_H_
     #define OUT_LAST_COMMIT_POSITION_H_
 
-    #define LAST_COMMIT_POSITION_NUM $revNum
-    #define LAST_COMMIT_POSITION "$revNum ($revShort)"
+    #define LAST_COMMIT_POSITION_NUM $(<.nix-files/REV_NUM)
+    #define LAST_COMMIT_POSITION "$(<.nix-files/REV_NUM) ($(<.nix-files/REV_SHORT))"
 
     #endif  // OUT_LAST_COMMIT_POSITION_H_
     EOF
```
