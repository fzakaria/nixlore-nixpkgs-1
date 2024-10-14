From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] ci: Add default.nix with exposed pkgs
Date: Mon, 14 Oct 2024 23:15:57 +0000
Message-ID: <348642.patch.4bedbf85a97b@nixpkgs.nixlore.dev>
In-Reply-To: <348642@nixpkgs.nixlore.dev>
References: <348642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348642/commits/4bedbf85a97b307cdb53b42f89e256fa1e7f5b55
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows reusing it in more places

(cherry picked from commit 1700d0058809db5fa3bf64cdde79c1f417d760ea)
---
 ci/default.nix | 27 +++++++++++++++++++++++++++
 shell.nix      | 15 ++-------------
 2 files changed, 29 insertions(+), 13 deletions(-)
 create mode 100644 ci/default.nix

diff --git a/ci/default.nix b/ci/default.nix
new file mode 100644
index 000000000000..fb5ca04fe728
--- /dev/null
+++ b/ci/default.nix
@@ -0,0 +1,27 @@
+let
+  pinnedNixpkgs = builtins.fromJSON (builtins.readFile ./pinned-nixpkgs.json);
+in
+{
+  system ? builtins.currentSystem,
+
+  nixpkgs ? null,
+}:
+let
+  nixpkgs' =
+    if nixpkgs == null then
+      fetchTarball {
+        url = "https://github.com/NixOS/nixpkgs/archive/${pinnedNixpkgs.rev}.tar.gz";
+        sha256 = pinnedNixpkgs.sha256;
+      }
+    else
+      nixpkgs;
+
+  pkgs = import nixpkgs' {
+    inherit system;
+    config = { };
+    overlays = [ ];
+  };
+in
+{
+  inherit pkgs;
+}
diff --git a/shell.nix b/shell.nix
index 9913ff5dbc7d..517e29c8b738 100644
--- a/shell.nix
+++ b/shell.nix
@@ -11,23 +11,12 @@
 #
 #     nix-shell --arg nixpkgs ./.
 #
-let
-  pinnedNixpkgs = builtins.fromJSON (builtins.readFile ci/pinned-nixpkgs.json);
-in
 {
   system ? builtins.currentSystem,
-
-  nixpkgs ? fetchTarball {
-    url = "https://github.com/NixOS/nixpkgs/archive/${pinnedNixpkgs.rev}.tar.gz";
-    sha256 = pinnedNixpkgs.sha256;
-  },
+  nixpkgs ? null,
 }:
 let
-  pkgs = import nixpkgs {
-    inherit system;
-    config = {};
-    overlays = [];
-  };
+  inherit (import ./ci { inherit nixpkgs system; }) pkgs;
 in
 pkgs.mkShellNoCC {
   packages = [
