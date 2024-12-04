From: "pedohorse" <13556996+pedohorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] houdini: make unwrapped installation an optionally fixed derivation
Date: Wed, 04 Dec 2024 15:51:39 +0000
Message-ID: <361799.patch.ecc79cd0821d@nixpkgs.nixlore.dev>
In-Reply-To: <361799@nixpkgs.nixlore.dev>
References: <361799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361799/commits/ecc79cd0821d4604711661cc5d38724afdfd4e3a
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/houdini/runtime-build.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/houdini/runtime-build.nix b/pkgs/by-name/ho/houdini/runtime-build.nix
index 1c3083ebb738..aa8f9308fd80 100644
--- a/pkgs/by-name/ho/houdini/runtime-build.nix
+++ b/pkgs/by-name/ho/houdini/runtime-build.nix
@@ -1,5 +1,5 @@
-{ stdenv, bc, version, src, eulaDate }:
-stdenv.mkDerivation {
+{ stdenv, bc, version, src, eulaDate, outputHash ? null }:
+stdenv.mkDerivation ({
   inherit version src;
   pname = "houdini-runtime";
 
@@ -16,7 +16,12 @@ stdenv.mkDerivation {
                       --accept-EULA ${eulaDate} \
                       $out
     echo "licensingMode = localValidator" >> $out/houdini/Licensing.opt  # does not seem to do anything any more. not sure, official docs do not say anything about it
+    sed -i 's@'"$out"'@$HFS@g' $out/packages/package_dirs.json  # this seem to be internal houdini tools unavailable to users anyway, but they break fixed-derivation
   '';
 
   dontFixup = true;
-}
+} // (if isNull outputHash then {} else {
+  inherit outputHash;
+  outputHashAlgo = "sha256";
+  outputHashMode = "recursive";
+}))
