From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] grist-core: init python unsandboxed
Date: Wed, 26 Jun 2024 12:28:52 +0000
Message-ID: <322633.patch.71fdfc18bd25@nixpkgs.nixlore.dev>
In-Reply-To: <322633@nixpkgs.nixlore.dev>
References: <322633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322633/commits/71fdfc18bd25230152fe94405fe02997fab25664
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grist-core/package.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grist-core/package.nix b/pkgs/by-name/gr/grist-core/package.nix
index a8005e8f62b1..2dbacb0662b0 100644
--- a/pkgs/by-name/gr/grist-core/package.nix
+++ b/pkgs/by-name/gr/grist-core/package.nix
@@ -1,5 +1,5 @@
-{ lib, stdenv, fetchFromGitHub, fetchYarnDeps, mkYarnPackage, mkYarnModules
-, yarn, python3, sqlite, nodejs, gvisor, coreutils
+{ lib, stdenv, fetchFromGitHub, fetchYarnDeps
+, yarn, python3, sqlite, nodejs, coreutils
 }: let
 
   pname = "grist-core";
@@ -17,6 +17,21 @@
     hash = "sha256-TxyQdI/tP7q6kevMQJbnXmaVhBiFOK+9C10feNupGxs=";
   };
 
+  gristPython = python3.withPackages (pkgs: with pkgs; [
+    ## see ${src}/sandbox/requirements3.in
+    friendly-traceback
+    openpyxl
+    astroid
+    roman
+    chardet
+    iso8601
+    phonenumbers
+    python-dateutil
+    six
+    sortedcontainers
+    unittest-xml-reporting
+  ]);
+
 in stdenv.mkDerivation {
 
   inherit pname version src;
@@ -65,7 +80,7 @@ in stdenv.mkDerivation {
     cp -R . $out/libexec/grist
     substitute ${./grist-run.sh.in} $out/bin/grist-run \
       --subst-var-by gristOut $out/libexec/grist \
-      --subst-var-by path ${lib.makeBinPath [ nodejs coreutils gvisor ]}
+      --subst-var-by path ${lib.makeBinPath [ nodejs coreutils gristPython ]}
     chmod +x $out/bin/grist-run
   '';
 
