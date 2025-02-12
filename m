From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.dream-httpaf: init at 1.0.0-alpha8
Date: Wed, 12 Feb 2025 08:33:49 +0000
Message-ID: <381398.patch.e26863bd4be1@nixpkgs.nixlore.dev>
In-Reply-To: <381398@nixpkgs.nixlore.dev>
References: <381398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381398/commits/e26863bd4be16d074c87057a78eaea1130b5507b
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/dream/httpaf.nix            | 23 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/dream/httpaf.nix

diff --git a/pkgs/development/ocaml-modules/dream/httpaf.nix b/pkgs/development/ocaml-modules/dream/httpaf.nix
new file mode 100644
index 000000000000..6ba186bceb7a
--- /dev/null
+++ b/pkgs/development/ocaml-modules/dream/httpaf.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildDunePackage,
+  dream-pure,
+  lwt_ppx,
+  httpun-ws,
+}:
+
+buildDunePackage {
+  pname = "dream-httpaf";
+
+  inherit (dream-pure) version src;
+
+  buildInputs = [ lwt_ppx ];
+  propagatedBuildInputs = [
+    dream-pure
+    httpun-ws
+  ];
+
+  meta = dream-pure.meta // {
+    description = "Shared http/af stack for Dream (server) and Hyper (client)";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 89ff519e88a9..4418bb88d782 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -383,6 +383,8 @@ let
 
     dot-merlin-reader = callPackage ../development/tools/ocaml/merlin/dot-merlin-reader.nix { };
 
+    dream-httpaf = callPackage ../development/ocaml-modules/dream/httpaf.nix { };
+
     dream-pure = callPackage ../development/ocaml-modules/dream/pure.nix { };
 
     dscheck = callPackage ../development/ocaml-modules/dscheck { };
