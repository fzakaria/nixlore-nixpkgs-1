From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] micronucleus: 2.04 -> 2.6, adopt, fix versioning, dynamic linking, final_attr, with lib fix
Date: Thu, 26 Jun 2025 18:50:49 +0000
Message-ID: <420314.patch.74de51390eba@nixpkgs.nixlore.dev>
In-Reply-To: <420314@nixpkgs.nixlore.dev>
References: <420314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420314/commits/74de51390eba0ebc80a204961776cf96e573c316
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/micronucleus/package.nix | 26 +++++++++++++++---------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/mi/micronucleus/package.nix b/pkgs/by-name/mi/micronucleus/package.nix
index 51369ef5a704..9e3298816a11 100644
--- a/pkgs/by-name/mi/micronucleus/package.nix
+++ b/pkgs/by-name/mi/micronucleus/package.nix
@@ -4,21 +4,24 @@
   fetchFromGitHub,
   lib,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "micronucleus";
-  version = "2.04";
+  version = "2.6";
 
-  sourceRoot = "${src.name}/commandline";
+  sourceRoot = "${finalAttrs.src.name}/commandline";
 
   src = fetchFromGitHub {
     owner = "micronucleus";
     repo = "micronucleus";
-    rev = version;
-    sha256 = "14msy9amlbflw5mqrbs57b7bby3nsgx43srr7215zyhfdgsla0in";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-IngVHeYgPUwSsboTZ5h55iLUxtdBSdugiLk5HbyHIvI=";
   };
 
   buildInputs = [ libusb-compat-0_1 ];
-  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "STATIC="
+  ];
 
   installPhase = ''
     mkdir -p $out/bin
@@ -27,11 +30,14 @@ stdenv.mkDerivation rec {
     cp 49-micronucleus.rules $out/lib/udev
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Upload tool for micronucleus";
     mainProgram = "micronucleus";
     homepage = "https://github.com/micronucleus/micronucleus";
-    license = licenses.gpl3;
-    maintainers = [ maintainers.cab404 ];
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [
+      cab404
+      kuflierl
+    ];
   };
-}
+})
