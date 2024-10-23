From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oxker: migrate to by-name
Date: Wed, 23 Oct 2024 19:33:11 +0000
Message-ID: <350762.patch.22726a048470@nixpkgs.nixlore.dev>
In-Reply-To: <350762@nixpkgs.nixlore.dev>
References: <350762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350762/commits/22726a048470aca8f9732aded37bcdeb45475cf1
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/oxker/default.nix | 22 ----------------------
 pkgs/by-name/ox/oxker/package.nix        | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 22 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/applications/misc/oxker/default.nix
 create mode 100644 pkgs/by-name/ox/oxker/package.nix

diff --git a/pkgs/applications/misc/oxker/default.nix b/pkgs/applications/misc/oxker/default.nix
deleted file mode 100644
index fba55f73ca7c..000000000000
--- a/pkgs/applications/misc/oxker/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ lib, fetchCrate, rustPlatform }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "oxker";
-  version = "0.8.0";
-
-  src = fetchCrate {
-    inherit pname version;
-    hash = "sha256-5FZDHKYv3/ZEzb0tsI7wxydDU0p7zwfhSG2i4UScf6s=";
-  };
-
-  cargoHash = "sha256-7SMIN6Nu9W6t27+YoCbJt0HCkNhw/ZU6pn6qRYvrgT8=";
-
-  meta = with lib; {
-    description = "Simple tui to view & control docker containers";
-    homepage = "https://github.com/mrjackwills/oxker";
-    changelog = "https://github.com/mrjackwills/oxker/blob/v${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ siph ];
-    mainProgram = "oxker";
-  };
-}
diff --git a/pkgs/by-name/ox/oxker/package.nix b/pkgs/by-name/ox/oxker/package.nix
new file mode 100644
index 000000000000..fba55f73ca7c
--- /dev/null
+++ b/pkgs/by-name/ox/oxker/package.nix
@@ -0,0 +1,22 @@
+{ lib, fetchCrate, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "oxker";
+  version = "0.8.0";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-5FZDHKYv3/ZEzb0tsI7wxydDU0p7zwfhSG2i4UScf6s=";
+  };
+
+  cargoHash = "sha256-7SMIN6Nu9W6t27+YoCbJt0HCkNhw/ZU6pn6qRYvrgT8=";
+
+  meta = with lib; {
+    description = "Simple tui to view & control docker containers";
+    homepage = "https://github.com/mrjackwills/oxker";
+    changelog = "https://github.com/mrjackwills/oxker/blob/v${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ siph ];
+    mainProgram = "oxker";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dcae4d59f5b3..0311a1098e48 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10892,8 +10892,6 @@ with pkgs;
 
   overmind = callPackage ../applications/misc/overmind { };
 
-  oxker = callPackage ../applications/misc/oxker { };
-
   oxlint = callPackage ../development/tools/oxlint { };
 
   ovito = qt6Packages.callPackage ../applications/graphics/ovito {
