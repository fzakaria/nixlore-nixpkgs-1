From: "Ali Caglayan" <alizter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ocamlPackages.memprof-limits: init at 0.2.1
Date: Mon, 10 Jun 2024 13:42:50 +0000
Message-ID: <318800.patch.53cbc3bc3f90@nixpkgs.nixlore.dev>
In-Reply-To: <318800@nixpkgs.nixlore.dev>
References: <318800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318800/commits/53cbc3bc3f90344dc860b32261f7b8dc78b5155d
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ali Caglayan <alizter@gmail.com>
---
 .../ocaml-modules/memprof-limits/default.nix  | 23 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/memprof-limits/default.nix

diff --git a/pkgs/development/ocaml-modules/memprof-limits/default.nix b/pkgs/development/ocaml-modules/memprof-limits/default.nix
new file mode 100644
index 000000000000..906bf9135c60
--- /dev/null
+++ b/pkgs/development/ocaml-modules/memprof-limits/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildDunePackage, fetchFromGitLab }:
+
+buildDunePackage rec {
+  pname = "memprof-limits";
+  version = "0.2.1";
+
+  src = fetchFromGitLab rec {
+    owner = "gadmm";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-Pmuln5TihPoPZuehZlqPfERif6lf7O+0454kW9y3aKc=";
+  };
+
+  minimalOCamlVersion = "4.12";
+
+  meta = with lib; {
+    homepage = "https://ocaml.org/p/memprof-limits/latest";
+    description =
+      "Memory limits, allocation limits, and thread cancellation for OCaml";
+    liscense = licenses.lgpl3;
+    maintainers = with maintainers; [ alizter ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 9185234ad38c..4b3729bd2164 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1048,6 +1048,8 @@ let
 
     mec = callPackage ../development/ocaml-modules/mec { };
 
+    memprof-limits = callPackage ../development/ocaml-modules/memprof-limits { };
+
     memtrace = callPackage ../development/ocaml-modules/memtrace { };
 
     menhir = callPackage ../development/ocaml-modules/menhir { };
