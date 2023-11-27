From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] armagetronad: reproducible build by setting version
Date: Mon, 27 Nov 2023 00:04:01 +0000
Message-ID: <270303.patch.d383e4489d35@nixpkgs.nixlore.dev>
In-Reply-To: <270303@nixpkgs.nixlore.dev>
References: <270303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270303/commits/d383e4489d35cfd93584be9f49a45931bcedf21c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6f41e0b9aff319adc25ada9d41a5d8effae5ed79)
---
 pkgs/games/armagetronad/default.nix | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/armagetronad/default.nix b/pkgs/games/armagetronad/default.nix
index 3b406c6a8b50..275b878d2619 100644
--- a/pkgs/games/armagetronad/default.nix
+++ b/pkgs/games/armagetronad/default.nix
@@ -79,6 +79,20 @@ let
   };
 
   mkArmagetron = { version, src, dedicatedServer ? false, extraBuildInputs ? [ ], extraNativeBuildInputs ? [ ] }@params:
+  let
+    # Split the version into the major and minor parts
+    versionParts = lib.splitString "-" version;
+    splitVersion = lib.splitString "." (builtins.elemAt versionParts 0);
+    majorVersion = builtins.concatStringsSep "." (lib.lists.take 2 splitVersion);
+
+    minorVersionPart =  parts: sep: expectedSize:
+      if builtins.length parts > expectedSize then
+        sep + (builtins.concatStringsSep sep (lib.lists.drop expectedSize parts))
+      else
+        "";
+
+    minorVersion = (minorVersionPart splitVersion "." 2) + (minorVersionPart versionParts "-" 1) + "-nixpkgs";
+  in
     stdenv.mkDerivation rec {
       pname = if dedicatedServer then "armagetronad-dedicated" else "armagetronad";
       inherit version src;
@@ -90,6 +104,11 @@ let
       preConfigure = ''
         patchShebangs .
 
+        # Create the version.
+        echo "${majorVersion}" > major_version
+        echo "${minorVersion}" > minor_version
+
+        echo "Bootstrapping version: $(<major_version)$(<minor_version)" >&2
         ./bootstrap.sh
       '';
 
@@ -115,9 +134,16 @@ let
       installCheckPhase = ''
         export XDG_RUNTIME_DIR=/tmp
         bin="$out/bin/${pname}"
+        version="$("$bin" --version || true)"
         prefix="$("$bin" --prefix || true)"
         rubber="$("$bin" --doc | grep -m1 CYCLE_RUBBER)"
-        if [ "$prefix" != "$out" ] || \
+
+        echo "Version: $version" >&2
+        echo "Prefix: $prefix" >&2
+        echo "Docstring: $rubber" >&2
+
+        if [[ "$version" != *"${version}"* ]] || \
+           [ "$prefix" != "$out" ] || \
            [[ ! "$rubber" =~ ^CYCLE_RUBBER[[:space:]]+Niceness[[:space:]]factor ]]; then
           exit 1
         fi
