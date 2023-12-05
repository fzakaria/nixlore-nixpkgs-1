From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ocamlPackages.kappa-server: init at 4.1-unstable-2023-11-30
Date: Tue, 05 Dec 2023 01:03:21 +0000
Message-ID: <272170.patch.893f97d5c2b7@nixpkgs.nixlore.dev>
In-Reply-To: <272170@nixpkgs.nixlore.dev>
References: <272170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272170/commits/893f97d5c2b7d56dc2a7e272a6026ad490f78a1e
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/kappa-server/default.nix    | 43 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/kappa-server/default.nix

diff --git a/pkgs/development/ocaml-modules/kappa-server/default.nix b/pkgs/development/ocaml-modules/kappa-server/default.nix
new file mode 100644
index 000000000000..432a2a187e31
--- /dev/null
+++ b/pkgs/development/ocaml-modules/kappa-server/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, buildDunePackage
+, num
+, re
+, yojson
+, lwt
+, fmt
+, logs
+, kappa-binaries
+, kappa-agents
+, cohttp-lwt-unix
+, atdgen-runtime
+, atdgen
+}:
+
+buildDunePackage {
+  pname = "kappa-server";
+  inherit (kappa-binaries) version src;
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
+    kappa-binaries
+    kappa-agents
+    cohttp-lwt-unix
+    atdgen-runtime
+  ];
+
+  meta = {
+    description = "HTTP server to query the Kappa tool suite";
+    homepage = "https://kappalanguage.org/";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ wegank ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 2799356a187e..e0ff7787a3cb 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -890,6 +890,8 @@ let
 
     kappa-library = callPackage ../development/ocaml-modules/kappa-library { };
 
+    kappa-server = callPackage ../development/ocaml-modules/kappa-server { };
+
     kcas = callPackage ../development/ocaml-modules/kcas { };
 
     ke = callPackage ../development/ocaml-modules/ke { };
