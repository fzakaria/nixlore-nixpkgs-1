From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensta: init at 0-unstable-2025-04-24
Date: Fri, 06 Jun 2025 19:34:41 +0000
Message-ID: <401446.r2905980275@nixpkgs.nixlore.dev>
In-Reply-To: <401446@nixpkgs.nixlore.dev>
References: <401446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401446#pullrequestreview-2905980275
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to fix the missing git revision

:clipboard: proposed patch
```patch
diff --git a/pkgs/by-name/op/opensta/package.nix b/pkgs/by-name/op/opensta/package.nix
index 411c47811976..76ae8d2ead44 100644
--- a/pkgs/by-name/op/opensta/package.nix
+++ b/pkgs/by-name/op/opensta/package.nix
@@ -21,7 +21,15 @@ stdenv.mkDerivation {
     owner = "parallaxsw";
     repo = "OpenSTA";
     rev = "eb8d39a7dd81b5ca2582ad9bbce0fb6e094b3e0f";
-    hash = "sha256-heOyVVqY6cQCiBI8IOQMTy0pSIF5C2/9CKe0S6Q77C4=";
+    hash = "sha256-HEz2U992zP6QTzHUjqwc/1Ga3E/NtwbEqQlV+5R2Ygc=";
+    leaveDotGit = true;
+    postFetch = ''
+      cd "$out"
+      git rev-parse HEAD > $out/HEAD
+      find "$out" -name .git -print0 | xargs -0 rm -rf
+      mkdir .git
+      mv HEAD .git/
+    '';
   };

   strictDeps = true;
```
_How to apply (pick either):_

a. `curl -L "https://gist.github.com/pbsds/7a63c2e475bda34207f81ae3c81390fd/raw" | git apply`
b. copy the patch above, run `git apply`, paste (typically `ctrl-shift-v`), press enter, then end the input with `ctrl-d`
