From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mupdf: 1.24.8 -> 1.24.9, fixes
Date: Thu, 19 Sep 2024 04:39:10 +0000
Message-ID: <342894.c2359962036@nixpkgs.nixlore.dev>
In-Reply-To: <342894@nixpkgs.nixlore.dev>
References: <342894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342894#issuecomment-2359962036
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sarahec Well I couldn't sleep. So I remember this issue now. Darwin will always fail for any Python package that uses an alternate version of the `python3Packages` set when it also utilizes the `desktopToDarwinBundle` setup hook (like `mupdf.override { python3 = python311 }`), because that hook erroneously propagates default `python3` via `python3Packages.icnsutil` and pollutes the `python311` build with `python312` references (and therefore fails to find the `python311Packages.libclang` since `python3` command is erroneously `${lib.getBin python312}/bin/python3` in the build)

Until we have a more proper fix for Python environment management when needing just bins from a python package, the easiest general fix for every package in this situation would be to do this diff (which has been in my nixpkgs `git stash` for a long time now... also see <https://github.com/NixOS/nixpkgs/pull/266544#pullrequestreview-1733320816>):
```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1254d45dda59..ca71039f4293 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1341,7 +1341,7 @@ with pkgs;
 
   desktopToDarwinBundle = makeSetupHook {
     name = "desktop-to-darwin-bundle-hook";
-    propagatedBuildInputs = [ writeDarwinBundle librsvg imagemagick python3Packages.icnsutil ];
+    propagatedBuildInputs = [ writeDarwinBundle librsvg imagemagick (onlyBin python3Packages.icnsutil) ];
   } ../build-support/setup-hooks/desktop-to-darwin-bundle.sh;
 
   keepBuildTree = makeSetupHook {
```
