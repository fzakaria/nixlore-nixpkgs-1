From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ocamlPackages.kappa-library: init at 4.1-unstable-2023-11-30
Date: Tue, 05 Dec 2023 01:03:18 +0000
Message-ID: <272170.patch.b1acd0089e23@nixpkgs.nixlore.dev>
In-Reply-To: <272170@nixpkgs.nixlore.dev>
References: <272170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272170/commits/b1acd0089e238305437c24c3c6b729cda60ad195
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/kappa-library/default.nix   | 44 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/kappa-library/default.nix

diff --git a/pkgs/development/ocaml-modules/kappa-library/default.nix b/pkgs/development/ocaml-modules/kappa-library/default.nix
new file mode 100644
index 000000000000..b750af65d198
--- /dev/null
+++ b/pkgs/development/ocaml-modules/kappa-library/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildDunePackage
+, fetchFromGitHub
+, num
+, re
+, yojson
+, lwt
+, stdlib-shims
+, fmt
+, logs
+, result
+, camlp-streams
+}:
+
+buildDunePackage {
+  pname = "kappa-library";
+  version = "4.1-unstable-2023-11-30";
+
+  src = fetchFromGitHub {
+    owner = "Kappa-Dev";
+    repo = "KappaTools";
+    rev = "e01791c5487be46e5912150e57375e4b83391a1e";
+    hash = "sha256-DINok0LviwO7UMhjjq9c0KGv9mdlpsbzivij2imOoxI=";
+  };
+
+  propagatedBuildInputs = [
+    num
+    re
+    yojson
+    lwt
+    stdlib-shims
+    fmt
+    logs
+    result
+    camlp-streams
+  ];
+
+  meta = {
+    description = "Public internals of the Kappa tool suite";
+    homepage = "https://kappalanguage.org/";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ wegank ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index e788578d669f..42db21e446d0 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -884,6 +884,8 @@ let
 
     kafka_lwt = callPackage ../development/ocaml-modules/kafka/lwt.nix { };
 
+    kappa-library = callPackage ../development/ocaml-modules/kappa-library { };
+
     kcas = callPackage ../development/ocaml-modules/kcas { };
 
     ke = callPackage ../development/ocaml-modules/ke { };
