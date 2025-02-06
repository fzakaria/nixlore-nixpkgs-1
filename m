From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.httpun-lwt: init at 0.2.0
Date: Thu, 06 Feb 2025 06:23:32 +0000
Message-ID: <379767.patch.7edd5ff9f52f@nixpkgs.nixlore.dev>
In-Reply-To: <379767@nixpkgs.nixlore.dev>
References: <379767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379767/commits/7edd5ff9f52fdbac54d8b426203b68f51e127128
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/httpun/lwt.nix | 24 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/httpun/lwt.nix

diff --git a/pkgs/development/ocaml-modules/httpun/lwt.nix b/pkgs/development/ocaml-modules/httpun/lwt.nix
new file mode 100644
index 000000000000..c4c671a8c4e6
--- /dev/null
+++ b/pkgs/development/ocaml-modules/httpun/lwt.nix
@@ -0,0 +1,24 @@
+{
+  buildDunePackage,
+  httpun,
+  lwt,
+  gluten,
+  gluten-lwt,
+}:
+
+buildDunePackage {
+  pname = "httpun-lwt";
+
+  inherit (httpun) version src;
+
+  propagatedBuildInputs = [
+    gluten
+    gluten-lwt
+    httpun
+    lwt
+  ];
+
+  meta = httpun.meta // {
+    description = "Lwt support for httpun";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 5af305fb8d7f..fb7bfc976099 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -709,6 +709,8 @@ let
 
     httpun-eio = callPackage ../development/ocaml-modules/httpun/eio.nix { };
 
+    httpun-lwt = callPackage ../development/ocaml-modules/httpun/lwt.nix { };
+
     httpun-types = callPackage ../development/ocaml-modules/httpun/types.nix { };
 
     httpun-ws = callPackage ../development/ocaml-modules/httpun-ws { };
