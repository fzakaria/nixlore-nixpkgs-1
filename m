From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.dream-pure: init at 1.0.0-alpha8
Date: Wed, 12 Feb 2025 08:33:48 +0000
Message-ID: <381398.patch.648f900d90a4@nixpkgs.nixlore.dev>
In-Reply-To: <381398@nixpkgs.nixlore.dev>
References: <381398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381398/commits/648f900d90a43861d4f76366ab19b55918843700
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/dream/pure.nix | 38 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/dream/pure.nix

diff --git a/pkgs/development/ocaml-modules/dream/pure.nix b/pkgs/development/ocaml-modules/dream/pure.nix
new file mode 100644
index 000000000000..884715f67cf3
--- /dev/null
+++ b/pkgs/development/ocaml-modules/dream/pure.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildDunePackage,
+  fetchurl,
+  lwt_ppx,
+  base64,
+  hmap,
+  lwt,
+  ptime,
+  uri,
+}:
+
+buildDunePackage rec {
+  pname = "dream-pure";
+  version = "1.0.0-alpha8";
+
+  src = fetchurl {
+    url = "https://github.com/aantron/dream/releases/download/${version}/dream-${version}.tar.gz";
+    hash = "sha256-I+2BKJDAP+XJl0pJYano5iEmvte8fX0UQLhGUslc8pY=";
+  };
+
+  buildInputs = [ lwt_ppx ];
+
+  propagatedBuildInputs = [
+    base64
+    hmap
+    lwt
+    ptime
+    uri
+  ];
+
+  meta = {
+    description = "Shared HTTP types for Dream (server) and Hyper (client)";
+    homepage = "https://aantron.github.io/dream/";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 73a1ce489819..89ff519e88a9 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -383,6 +383,8 @@ let
 
     dot-merlin-reader = callPackage ../development/tools/ocaml/merlin/dot-merlin-reader.nix { };
 
+    dream-pure = callPackage ../development/ocaml-modules/dream/pure.nix { };
+
     dscheck = callPackage ../development/ocaml-modules/dscheck { };
 
     dssi = callPackage ../development/ocaml-modules/dssi { };
