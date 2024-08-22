From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] coqPackages.async-test: init at 0.1.0
Date: Thu, 22 Aug 2024 13:36:03 +0000
Message-ID: <336544.patch.67971fe7a16d@nixpkgs.nixlore.dev>
In-Reply-To: <336544@nixpkgs.nixlore.dev>
References: <336544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336544/commits/67971fe7a16d92d02ba83cdd492f047f01779bc3
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/async-test/default.nix        | 24 +++++++++++++++++++
 pkgs/top-level/coq-packages.nix               |  1 +
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/coq-modules/async-test/default.nix

diff --git a/pkgs/development/coq-modules/async-test/default.nix b/pkgs/development/coq-modules/async-test/default.nix
new file mode 100644
index 000000000000..9a2caf0a0016
--- /dev/null
+++ b/pkgs/development/coq-modules/async-test/default.nix
@@ -0,0 +1,24 @@
+{ lib, mkCoqDerivation, coq, itree-io, json, QuickChick, version ? null }:
+
+mkCoqDerivation {
+  pname = "async-test";
+  owner = "liyishuai";
+  repo = "coq-async-test";
+  inherit version;
+
+  defaultVersion = let inherit (lib.versions) range; in
+    lib.switch coq.coq-version [
+      { case = range "8.12" "8.20"; out = "0.1.0"; }
+    ] null;
+  release = {
+    "0.1.0".sha256  = "sha256-0DBUS20337tpBi64mlJIWTQvIAdUvWbFCM9Sat7MEA8=";
+  };
+  releaseRev = v: "v${v}";
+
+  propagatedBuildInputs = [ itree-io json QuickChick ];
+
+  meta = {
+    description = "From interaction trees to asynchronous tests.";
+    license = lib.licenses.mpl20;
+  };
+}
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index ad50cb242455..e65d870f110e 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -19,6 +19,7 @@ let
 
       aac-tactics = callPackage ../development/coq-modules/aac-tactics {};
       addition-chains = callPackage ../development/coq-modules/addition-chains {};
+      async-test = callPackage ../development/coq-modules/async-test {};
       atbr = callPackage ../development/coq-modules/atbr {};
       autosubst = callPackage ../development/coq-modules/autosubst {};
       bignums = if lib.versionAtLeast coq.coq-version "8.6"
