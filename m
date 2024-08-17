From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwfv: move to pkgs/by-name
Date: Sat, 17 Aug 2024 18:49:10 +0000
Message-ID: <335435.patch.c1fba2e31bd6@nixpkgs.nixlore.dev>
In-Reply-To: <335435@nixpkgs.nixlore.dev>
References: <335435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335435/commits/c1fba2e31bd61fb67f26fd52769524ffcb55349a
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/dwfv/default.nix      | 21 -------------------
 pkgs/by-name/dw/dwfv/package.nix              | 21 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 21 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/applications/science/electronics/dwfv/default.nix
 create mode 100644 pkgs/by-name/dw/dwfv/package.nix

diff --git a/pkgs/applications/science/electronics/dwfv/default.nix b/pkgs/applications/science/electronics/dwfv/default.nix
deleted file mode 100644
index 950182954af1..000000000000
--- a/pkgs/applications/science/electronics/dwfv/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ lib, rustPlatform, fetchCrate }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "dwfv";
-  version = "0.4.1";
-
-  src = fetchCrate {
-    inherit version pname;
-    hash = "sha256-JzOD0QQfDfIkJQATxGpyJBrFg5l6lkkAXY2qv9bir3c=";
-  };
-
-  cargoHash = "sha256-nmnpHz9sCRlxOngcSrW+oktYIKM/A295/a03fUf3ofw=";
-
-  meta = with lib; {
-    description = "Simple digital waveform viewer with vi-like key bindings";
-    mainProgram = "dwfv";
-    homepage = "https://github.com/psurply/dwfv";
-    license = licenses.mit;
-    maintainers = with maintainers; [ newam ];
-  };
-}
diff --git a/pkgs/by-name/dw/dwfv/package.nix b/pkgs/by-name/dw/dwfv/package.nix
new file mode 100644
index 000000000000..950182954af1
--- /dev/null
+++ b/pkgs/by-name/dw/dwfv/package.nix
@@ -0,0 +1,21 @@
+{ lib, rustPlatform, fetchCrate }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "dwfv";
+  version = "0.4.1";
+
+  src = fetchCrate {
+    inherit version pname;
+    hash = "sha256-JzOD0QQfDfIkJQATxGpyJBrFg5l6lkkAXY2qv9bir3c=";
+  };
+
+  cargoHash = "sha256-nmnpHz9sCRlxOngcSrW+oktYIKM/A295/a03fUf3ofw=";
+
+  meta = with lib; {
+    description = "Simple digital waveform viewer with vi-like key bindings";
+    mainProgram = "dwfv";
+    homepage = "https://github.com/psurply/dwfv";
+    license = licenses.mit;
+    maintainers = with maintainers; [ newam ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac8289c8191b..eaa1a518320e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18024,8 +18024,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  dwfv = callPackage ../applications/science/electronics/dwfv { };
-
   dwz = callPackage ../development/tools/misc/dwz { };
 
   easypdkprog = callPackage ../development/embedded/easypdkprog { };
