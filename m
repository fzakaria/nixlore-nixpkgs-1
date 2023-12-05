From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ocamlPackages.kappa-binaries: init at 4.1-unstable-2023-11-30
Date: Tue, 05 Dec 2023 01:03:20 +0000
Message-ID: <272170.patch.0cc5d481243b@nixpkgs.nixlore.dev>
In-Reply-To: <272170@nixpkgs.nixlore.dev>
References: <272170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272170/commits/0cc5d481243bc6da15cc721a01867aa89e54ab73
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/kappa-binaries/default.nix  | 32 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/kappa-binaries/default.nix

diff --git a/pkgs/development/ocaml-modules/kappa-binaries/default.nix b/pkgs/development/ocaml-modules/kappa-binaries/default.nix
new file mode 100644
index 000000000000..a69506aa0a58
--- /dev/null
+++ b/pkgs/development/ocaml-modules/kappa-binaries/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildDunePackage
+, num
+, re
+, yojson
+, lwt
+, fmt
+, logs
+, kappa-library
+}:
+
+buildDunePackage {
+  pname = "kappa-binaries";
+  inherit (kappa-library) version src;
+
+  propagatedBuildInputs = [
+    num
+    re
+    yojson
+    lwt
+    fmt
+    logs
+    kappa-library
+  ];
+
+  meta = {
+    description = "Command line interfaces of the Kappa tool suite";
+    homepage = "https://kappalanguage.org/";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ wegank ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 1607d6b3b3ff..2799356a187e 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -886,6 +886,8 @@ let
 
     kappa-agents = callPackage ../development/ocaml-modules/kappa-agents { };
 
+    kappa-binaries = callPackage ../development/ocaml-modules/kappa-binaries { };
+
     kappa-library = callPackage ../development/ocaml-modules/kappa-library { };
 
     kcas = callPackage ../development/ocaml-modules/kcas { };
