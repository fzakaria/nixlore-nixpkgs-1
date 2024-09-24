From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ocamlPackages.httpun-eio: init at 0.2.0
Date: Tue, 24 Sep 2024 18:45:14 +0000
Message-ID: <344267.patch.926093efd324@nixpkgs.nixlore.dev>
In-Reply-To: <344267@nixpkgs.nixlore.dev>
References: <344267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344267/commits/926093efd324b0e68b45874a586b2af2ca329583
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/httpun/eio.nix | 16 ++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/httpun/eio.nix

diff --git a/pkgs/development/ocaml-modules/httpun/eio.nix b/pkgs/development/ocaml-modules/httpun/eio.nix
new file mode 100644
index 000000000000..1b3160d699f1
--- /dev/null
+++ b/pkgs/development/ocaml-modules/httpun/eio.nix
@@ -0,0 +1,16 @@
+{ buildDunePackage
+, httpun
+, gluten-eio
+}:
+
+buildDunePackage {
+  pname = "httpun-eio";
+
+  inherit (httpun) src version;
+
+  propagatedBuildInputs = [ gluten-eio httpun ];
+
+  meta = httpun.meta // {
+    description = "EIO support for httpun";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index c3c71efa41e0..4f98f1ff6963 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -693,6 +693,8 @@ let
 
     httpun = callPackage ../development/ocaml-modules/httpun { };
 
+    httpun-eio = callPackage ../development/ocaml-modules/httpun/eio.nix { };
+
     httpun-types = callPackage ../development/ocaml-modules/httpun/types.nix { };
 
     hxd = callPackage ../development/ocaml-modules/hxd { };
