From: "siph" <dawkins.chris.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxker: migrate to by-name
Date: Mon, 23 Oct 2023 18:41:37 +0000
Message-ID: <263001.patch.739070712cbb@nixpkgs.nixlore.dev>
In-Reply-To: <263001@nixpkgs.nixlore.dev>
References: <263001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263001/commits/739070712cbb6ab8eeb698f4d3c94888145174fa
X-GitHub-Login: siph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/oxker/default.nix | 21 ---------------------
 pkgs/by-name/ox/oxker/package.nix        | 21 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 21 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/applications/misc/oxker/default.nix
 create mode 100644 pkgs/by-name/ox/oxker/package.nix

diff --git a/pkgs/applications/misc/oxker/default.nix b/pkgs/applications/misc/oxker/default.nix
deleted file mode 100644
index 2e22cdbd1b3a..000000000000
--- a/pkgs/applications/misc/oxker/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ lib, fetchCrate, rustPlatform }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "oxker";
-  version = "0.3.3";
-
-  src = fetchCrate {
-    inherit pname version;
-    sha256 = "sha256-2zdsVItGZYQydpC9E/uCbzOE9Xoh7zTqa9DpxA5qNCc=";
-  };
-
-  cargoHash = "sha256-FXYFQpiK2BGUz9GjsUPS9LWPeezbBQ3A33juoVCl71g=";
-
-  meta = with lib; {
-    description = "A simple tui to view & control docker containers";
-    homepage = "https://github.com/mrjackwills/oxker";
-    changelog = "https://github.com/mrjackwills/oxker/blob/v${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ siph ];
-  };
-}
diff --git a/pkgs/by-name/ox/oxker/package.nix b/pkgs/by-name/ox/oxker/package.nix
new file mode 100644
index 000000000000..2e22cdbd1b3a
--- /dev/null
+++ b/pkgs/by-name/ox/oxker/package.nix
@@ -0,0 +1,21 @@
+{ lib, fetchCrate, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "oxker";
+  version = "0.3.3";
+
+  src = fetchCrate {
+    inherit pname version;
+    sha256 = "sha256-2zdsVItGZYQydpC9E/uCbzOE9Xoh7zTqa9DpxA5qNCc=";
+  };
+
+  cargoHash = "sha256-FXYFQpiK2BGUz9GjsUPS9LWPeezbBQ3A33juoVCl71g=";
+
+  meta = with lib; {
+    description = "A simple tui to view & control docker containers";
+    homepage = "https://github.com/mrjackwills/oxker";
+    changelog = "https://github.com/mrjackwills/oxker/blob/v${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ siph ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bdcbe115f01f..4cf891ac8fde 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11764,8 +11764,6 @@ with pkgs;
 
   overmind = callPackage ../applications/misc/overmind { };
 
-  oxker = callPackage ../applications/misc/oxker { };
-
   oxlint = callPackage ../development/tools/oxlint { };
 
   ovh-ttyrec = callPackage ../tools/misc/ovh-ttyrec { };
