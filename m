From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ocamlPackages.h2-eio: init at 0.13.0
Date: Tue, 24 Sep 2024 18:45:16 +0000
Message-ID: <344267.patch.057657992831@nixpkgs.nixlore.dev>
In-Reply-To: <344267@nixpkgs.nixlore.dev>
References: <344267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344267/commits/057657992831d6c63003c1b7ec70725c119e9553
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/h2/eio.nix | 18 ++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix         |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/h2/eio.nix

diff --git a/pkgs/development/ocaml-modules/h2/eio.nix b/pkgs/development/ocaml-modules/h2/eio.nix
new file mode 100644
index 000000000000..0beb6f3e086e
--- /dev/null
+++ b/pkgs/development/ocaml-modules/h2/eio.nix
@@ -0,0 +1,18 @@
+{ buildDunePackage
+, h2
+, eio
+, gluten-eio
+}:
+
+buildDunePackage {
+  pname = "h2-eio";
+
+  inherit (h2) src version;
+
+  propagatedBuildInputs = [ eio gluten-eio h2 ];
+
+  meta = h2.meta // {
+    description = "EIO support for h2";
+  };
+}
+
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 152270cf5fab..3cbb1dc8a4bc 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -660,6 +660,8 @@ let
 
     h2 = callPackage ../development/ocaml-modules/h2 { };
 
+    h2-eio = callPackage ../development/ocaml-modules/h2/eio.nix { };
+
     hack_parallel = callPackage ../development/ocaml-modules/hack_parallel { };
 
     hacl-star = callPackage ../development/ocaml-modules/hacl-star { };
