From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] coqPackages.http: init at 0.2.1
Date: Thu, 22 Aug 2024 13:36:04 +0000
Message-ID: <336544.patch.d8fd74d056c1@nixpkgs.nixlore.dev>
In-Reply-To: <336544@nixpkgs.nixlore.dev>
References: <336544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336544/commits/d8fd74d056c1ce6fdcdaafcafb1804e499204707
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/async-test/default.nix        |  2 +-
 pkgs/development/coq-modules/http/default.nix | 28 +++++++++++++++++++
 pkgs/top-level/coq-packages.nix               |  1 +
 3 files changed, 30 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/coq-modules/http/default.nix

diff --git a/pkgs/development/coq-modules/async-test/default.nix b/pkgs/development/coq-modules/async-test/default.nix
index 9a2caf0a0016..a6ec799db9c5 100644
--- a/pkgs/development/coq-modules/async-test/default.nix
+++ b/pkgs/development/coq-modules/async-test/default.nix
@@ -8,7 +8,7 @@ mkCoqDerivation {
 
   defaultVersion = let inherit (lib.versions) range; in
     lib.switch coq.coq-version [
-      { case = range "8.12" "8.20"; out = "0.1.0"; }
+      { case = range "8.12" "8.19"; out = "0.1.0"; }
     ] null;
   release = {
     "0.1.0".sha256  = "sha256-0DBUS20337tpBi64mlJIWTQvIAdUvWbFCM9Sat7MEA8=";
diff --git a/pkgs/development/coq-modules/http/default.nix b/pkgs/development/coq-modules/http/default.nix
new file mode 100644
index 000000000000..dafa5532523b
--- /dev/null
+++ b/pkgs/development/coq-modules/http/default.nix
@@ -0,0 +1,28 @@
+{ lib, mkCoqDerivation, coq, QuickChick, async-test, version ? null }:
+
+mkCoqDerivation {
+  pname = "http";
+  owner = "liyishuai";
+  repo = "coq-http";
+  inherit version;
+
+  defaultVersion = let inherit (lib.versions) range; in
+    lib.switch coq.coq-version [
+      { case = range "8.14" "8.19"; out = "0.2.1"; }
+    ] null;
+  release = {
+    "0.2.1".sha256  = "sha256-CIcaXEojNdajXNoMBjGlQRc1sOJSKgUlditNxbNSPgk=";
+  };
+  releaseRev = v: "v${v}";
+
+  propagatedBuildInputs = [ QuickChick async-test ];
+
+  configurePhase = ''
+    sed -e 's/^	install extract.*//' -i Makefile
+  '';
+
+  meta = {
+    description = "HTTP specification in Coq, testable and verifiable";
+    license = lib.licenses.mpl20;
+  };
+}
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index e65d870f110e..418a7b6f308a 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -73,6 +73,7 @@ let
       hierarchy-builder = callPackage ../development/coq-modules/hierarchy-builder {};
       high-school-geometry = callPackage ../development/coq-modules/high-school-geometry {};
       HoTT = callPackage ../development/coq-modules/HoTT {};
+      http = callPackage ../development/coq-modules/http {};
       hydra-battles = callPackage ../development/coq-modules/hydra-battles {};
       interval = callPackage ../development/coq-modules/interval {};
       InfSeqExt = callPackage ../development/coq-modules/InfSeqExt {};
