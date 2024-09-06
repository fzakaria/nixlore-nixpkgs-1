From: "Walter Huf" <hufman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mfcuk: package tmpls_fingerprints data
Date: Fri, 06 Sep 2024 04:47:09 +0000
Message-ID: <339980.patch.a6ce07714cb1@nixpkgs.nixlore.dev>
In-Reply-To: <339980@nixpkgs.nixlore.dev>
References: <339980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339980/commits/a6ce07714cb1e47b8cbc2aaf62c6cf254e426f9a
X-GitHub-Login: hufman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/mfcuk/default.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/security/mfcuk/default.nix b/pkgs/tools/security/mfcuk/default.nix
index 74761dd994e8..0196962cdbdc 100644
--- a/pkgs/tools/security/mfcuk/default.nix
+++ b/pkgs/tools/security/mfcuk/default.nix
@@ -1,17 +1,28 @@
-{ lib, stdenv, fetchurl, pkg-config, libnfc }:
+{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config, libnfc }:
 
 stdenv.mkDerivation {
   pname = "mfcuk";
   version = "0.3.8";
 
-  src = fetchurl {
-    url = "https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/mfcuk/mfcuk-0.3.8.tar.gz";
-    sha256 = "0m9sy61rsbw63xk05jrrmnyc3xda0c3m1s8pg3sf8ijbbdv9axcp";
+  src = fetchFromGitHub {
+    owner = "nfc-tools";
+    repo = "mfcuk";
+    rev = "mfcuk-0.3.8";
+    hash = "sha256-eSJHO0Dew8JqU0u52wDqafK5EHgqXqO5IZBcjXSGwaA=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
   buildInputs = [ libnfc ];
 
+  postConfigure = ''
+    substituteInPlace src/mfcuk_finger.c --replace ./data/ $out/share/
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share
+    cp -r src/data/tmpls_fingerprints $out/share/
+  '';
+
   meta = with lib; {
     description = "MiFare Classic Universal toolKit";
     mainProgram = "mfcuk";
