From: "GGG" <gggkiller2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnetCorePackages.patchNupkgs: fix patchelf usage
Date: Mon, 09 Dec 2024 02:34:39 +0000
Message-ID: <363441.patch.61192d3cf545@nixpkgs.nixlore.dev>
In-Reply-To: <363441@nixpkgs.nixlore.dev>
References: <363441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363441/commits/61192d3cf5451e6fe8198e162125d96d172b209f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a00e463c988fc0dcba4a41a45bbcbda4214d8534)
---
 pkgs/development/compilers/dotnet/patch-nupkgs.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/patch-nupkgs.nix b/pkgs/development/compilers/dotnet/patch-nupkgs.nix
index 6885d8df71f3..c09435cde540 100644
--- a/pkgs/development/compilers/dotnet/patch-nupkgs.nix
+++ b/pkgs/development/compilers/dotnet/patch-nupkgs.nix
@@ -51,14 +51,17 @@ writeShellScriptBin "patch-nupkgs" (
       find "$x" -type f -print0 | while IFS= read -rd "" p; do
         if [[ "$p" != *.nix-patched ]] \
           && isELF "$p" \
-          && ${patchelf}/bin/patchelf --print-interpreter "$p" &>/dev/null; then
+          && interpreter=$(${patchelf}/bin/patchelf --print-interpreter "$p") \
+          && [ -n "$interpreter" ]; then
           tmp="$p".$$.nix-patched
           # if this fails to copy then another process must have patched it
           cp --reflink=auto "$p" "$tmp" || continue
           echo "Patchelfing $p as $tmp"
+
           ${patchelf}/bin/patchelf \
             --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" \
-            "$tmp" ||:
+            "$tmp"
+
           # This makes sure that if the binary requires some specific runtime dependencies, it can find it.
           # This fixes dotnet-built binaries like crossgen2
           ${patchelf}/bin/patchelf \
@@ -69,7 +72,8 @@ writeShellScriptBin "patch-nupkgs" (
             "$tmp"
           ${patchelf}/bin/patchelf \
             --add-rpath "${binaryRPath}" \
-            "$tmp" ||:
+            "$tmp"
+
           mv "$tmp" "$p"
         fi
       done
