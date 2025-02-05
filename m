From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.multipart_form-lwt: init at 0.6.0
Date: Wed, 05 Feb 2025 05:51:43 +0000
Message-ID: <379502.patch.867888dfcfb3@nixpkgs.nixlore.dev>
In-Reply-To: <379502@nixpkgs.nixlore.dev>
References: <379502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379502/commits/867888dfcfb3ad86de1666818070b4694551ceba
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/multipart_form/lwt.nix        | 17 +++++++++++++++++
 pkgs/top-level/ocaml-packages.nix               |  2 ++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/multipart_form/lwt.nix

diff --git a/pkgs/development/ocaml-modules/multipart_form/lwt.nix b/pkgs/development/ocaml-modules/multipart_form/lwt.nix
new file mode 100644
index 000000000000..9644e3ff10d6
--- /dev/null
+++ b/pkgs/development/ocaml-modules/multipart_form/lwt.nix
@@ -0,0 +1,17 @@
+{
+  buildDunePackage,
+  multipart_form,
+  lwt,
+}:
+
+buildDunePackage {
+  pname = "multipart_form-lwt";
+
+  inherit (multipart_form) version src meta;
+
+  propagatedBuildInputs = [
+    lwt
+    multipart_form
+
+  ];
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 68afc5c156bd..658b49228609 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1246,6 +1246,8 @@ let
 
     multipart_form =  callPackage ../development/ocaml-modules/multipart_form { };
 
+    multipart_form-lwt =  callPackage ../development/ocaml-modules/multipart_form/lwt.nix { };
+
     multipart-form-data =  callPackage ../development/ocaml-modules/multipart-form-data { };
 
     mustache =  callPackage ../development/ocaml-modules/mustache { };
