From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.caqti-eio: init at 2.2.4
Date: Mon, 16 Jun 2025 17:39:09 +0000
Message-ID: <417289.patch.7c4970098107@nixpkgs.nixlore.dev>
In-Reply-To: <417289@nixpkgs.nixlore.dev>
References: <417289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417289/commits/7c497009810759cb94dd35a901ae65b95d1461a4
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/caqti/eio.nix | 23 ++++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/caqti/eio.nix

diff --git a/pkgs/development/ocaml-modules/caqti/eio.nix b/pkgs/development/ocaml-modules/caqti/eio.nix
new file mode 100644
index 000000000000..4290da755539
--- /dev/null
+++ b/pkgs/development/ocaml-modules/caqti/eio.nix
@@ -0,0 +1,23 @@
+{
+  buildDunePackage,
+  caqti,
+  logs,
+  eio,
+}:
+
+buildDunePackage {
+  pname = "caqti-eio";
+  inherit (caqti) version src;
+
+  minimalOCamlVersion = "5.1";
+
+  propagatedBuildInputs = [
+    caqti
+    logs
+    eio
+  ];
+
+  meta = caqti.meta // {
+    description = "Eio support for Caqti";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index e9bee00dcd49..46c62c707e5a 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -190,6 +190,8 @@ let
 
         caqti-dynload = callPackage ../development/ocaml-modules/caqti/dynload.nix { };
 
+        caqti-eio = callPackage ../development/ocaml-modules/caqti/eio.nix { };
+
         caqti-lwt = callPackage ../development/ocaml-modules/caqti/lwt.nix { };
 
         caqti-type-calendar = callPackage ../development/ocaml-modules/caqti/type-calendar.nix { };
