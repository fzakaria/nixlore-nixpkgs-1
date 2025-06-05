From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.hc: init at 0.5
Date: Thu, 05 Jun 2025 01:04:23 +0000
Message-ID: <414099.patch.85216983cab6@nixpkgs.nixlore.dev>
In-Reply-To: <414099@nixpkgs.nixlore.dev>
References: <414099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414099/commits/85216983cab6970506f3daac8e3bada17369cb3c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/ocaml-modules/hc/default.nix | 27 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/hc/default.nix

diff --git a/pkgs/development/ocaml-modules/hc/default.nix b/pkgs/development/ocaml-modules/hc/default.nix
new file mode 100644
index 000000000000..ed7ccb88456e
--- /dev/null
+++ b/pkgs/development/ocaml-modules/hc/default.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildDunePackage,
+  fetchurl,
+}:
+
+buildDunePackage rec {
+  pname = "hc";
+  version = "0.5";
+
+  # upstream git server is misconfigured and cannot be cloned
+  src = fetchurl {
+    url = "https://git.zapashcanon.fr/zapashcanon/hc/archive/${version}.tar.gz";
+    hash = "sha256-xGPScoIMwGwWnep3XRADkpHK+w0b/g1nJI5lgY5K6Xg=";
+  };
+
+  doCheck = true;
+
+  meta = {
+    description = "Library for hash consing";
+    homepage = "https://ocaml.org/p/hc/";
+    downloadPage = "https://git.zapashcanon.fr/zapashcanon/hc";
+    changelog = "https://git.zapashcanon.fr/zapashcanon/hc/src/tag/${version}/CHANGES.md";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.ethancedwards8 ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 215827d0b2c4..6e6edaa34b42 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -719,6 +719,8 @@ let
 
         hashcons = callPackage ../development/ocaml-modules/hashcons { };
 
+        hc = callPackage ../development/ocaml-modules/hc { };
+
         hex = callPackage ../development/ocaml-modules/hex { };
 
         hidapi = callPackage ../development/ocaml-modules/hidapi { };
