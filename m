From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ocamlPackages.kappa-agents: init at 4.1-unstable-2023-11-30
Date: Tue, 05 Dec 2023 01:03:19 +0000
Message-ID: <272170.patch.e87b35f36fd4@nixpkgs.nixlore.dev>
In-Reply-To: <272170@nixpkgs.nixlore.dev>
References: <272170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272170/commits/e87b35f36fd445485ce3b1e907b9bf47aff09fc5
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/kappa-agents/default.nix    | 39 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/kappa-agents/default.nix

diff --git a/pkgs/development/ocaml-modules/kappa-agents/default.nix b/pkgs/development/ocaml-modules/kappa-agents/default.nix
new file mode 100644
index 000000000000..58608dfa4ff5
--- /dev/null
+++ b/pkgs/development/ocaml-modules/kappa-agents/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildDunePackage
+, num
+, re
+, yojson
+, lwt
+, fmt
+, logs
+, kappa-library
+, atdgen-runtime
+, atdgen
+}:
+
+buildDunePackage {
+  pname = "kappa-agents";
+  inherit (kappa-library) version src;
+
+  nativeBuildInputs = [
+    atdgen
+  ];
+
+  propagatedBuildInputs = [
+    num
+    re
+    yojson
+    lwt
+    fmt
+    logs
+    kappa-library
+    atdgen-runtime
+  ];
+
+  meta = {
+    description = "Backends for an interactive use of the Kappa tool suite";
+    homepage = "https://kappalanguage.org/";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ wegank ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 42db21e446d0..1607d6b3b3ff 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -884,6 +884,8 @@ let
 
     kafka_lwt = callPackage ../development/ocaml-modules/kafka/lwt.nix { };
 
+    kappa-agents = callPackage ../development/ocaml-modules/kappa-agents { };
+
     kappa-library = callPackage ../development/ocaml-modules/kappa-library { };
 
     kcas = callPackage ../development/ocaml-modules/kcas { };
