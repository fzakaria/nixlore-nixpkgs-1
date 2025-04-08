From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] wireguard-go: move to by-name
Date: Tue, 08 Apr 2025 02:49:05 +0000
Message-ID: <396987.patch.fc42896d3bd1@nixpkgs.nixlore.dev>
In-Reply-To: <396987@nixpkgs.nixlore.dev>
References: <396987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396987/commits/fc42896d3bd1b18af0f869b1476bd02f3d7fa82d
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wireguard-go/package.nix      | 61 +++++++++++++++++++
 .../tools/networking/wireguard-go/default.nix | 61 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 61 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/wi/wireguard-go/package.nix
 delete mode 100644 pkgs/tools/networking/wireguard-go/default.nix

diff --git a/pkgs/by-name/wi/wireguard-go/package.nix b/pkgs/by-name/wi/wireguard-go/package.nix
new file mode 100644
index 000000000000..fbc5ad5ee595
--- /dev/null
+++ b/pkgs/by-name/wi/wireguard-go/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildGoModule,
+  fetchzip,
+  testers,
+  wireguard-go,
+}:
+
+buildGoModule (
+  finalAttrs:
+  let
+    rev = "12269c2761734b15625017d8565745096325392f";
+    shortVer = "${finalAttrs.version} (${lib.substring 0 7 rev})";
+  in
+  {
+    pname = "wireguard-go";
+    version = "0-unstable-2023-12-11";
+
+    src = fetchzip {
+      url = "https://git.zx2c4.com/wireguard-go/snapshot/wireguard-go-${rev}.tar.xz";
+      hash = "sha256-br7/dwr/e4HvBGJXh+6lWqxBUezt5iZNy9BFqEA1bLk=";
+    };
+
+    postPatch = ''
+      # Skip formatting tests
+      rm -f format_test.go
+
+      # Inject version
+      printf 'package main\n\nconst Version = "${shortVer}"' > version.go
+    '';
+
+    vendorHash = "sha256-RqZ/3+Xus5N1raiUTUpiKVBs/lrJQcSwr1dJib2ytwc=";
+
+    subPackages = [ "." ];
+
+    ldflags = [
+      "-s"
+      "-w"
+    ];
+
+    postInstall = ''
+      mv $out/bin/wireguard $out/bin/wireguard-go
+    '';
+
+    passthru.tests.version = testers.testVersion {
+      package = wireguard-go;
+      version = "v${shortVer}";
+    };
+
+    meta = with lib; {
+      description = "Userspace Go implementation of WireGuard";
+      homepage = "https://git.zx2c4.com/wireguard-go/about/";
+      license = licenses.mit;
+      maintainers = with maintainers; [
+        kirelagin
+        zx2c4
+      ];
+      mainProgram = "wireguard-go";
+    };
+  }
+)
diff --git a/pkgs/tools/networking/wireguard-go/default.nix b/pkgs/tools/networking/wireguard-go/default.nix
deleted file mode 100644
index fbc5ad5ee595..000000000000
--- a/pkgs/tools/networking/wireguard-go/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchzip,
-  testers,
-  wireguard-go,
-}:
-
-buildGoModule (
-  finalAttrs:
-  let
-    rev = "12269c2761734b15625017d8565745096325392f";
-    shortVer = "${finalAttrs.version} (${lib.substring 0 7 rev})";
-  in
-  {
-    pname = "wireguard-go";
-    version = "0-unstable-2023-12-11";
-
-    src = fetchzip {
-      url = "https://git.zx2c4.com/wireguard-go/snapshot/wireguard-go-${rev}.tar.xz";
-      hash = "sha256-br7/dwr/e4HvBGJXh+6lWqxBUezt5iZNy9BFqEA1bLk=";
-    };
-
-    postPatch = ''
-      # Skip formatting tests
-      rm -f format_test.go
-
-      # Inject version
-      printf 'package main\n\nconst Version = "${shortVer}"' > version.go
-    '';
-
-    vendorHash = "sha256-RqZ/3+Xus5N1raiUTUpiKVBs/lrJQcSwr1dJib2ytwc=";
-
-    subPackages = [ "." ];
-
-    ldflags = [
-      "-s"
-      "-w"
-    ];
-
-    postInstall = ''
-      mv $out/bin/wireguard $out/bin/wireguard-go
-    '';
-
-    passthru.tests.version = testers.testVersion {
-      package = wireguard-go;
-      version = "v${shortVer}";
-    };
-
-    meta = with lib; {
-      description = "Userspace Go implementation of WireGuard";
-      homepage = "https://git.zx2c4.com/wireguard-go/about/";
-      license = licenses.mit;
-      maintainers = with maintainers; [
-        kirelagin
-        zx2c4
-      ];
-      mainProgram = "wireguard-go";
-    };
-  }
-)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 598fee2bfcba..4d5d03712451 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5674,8 +5674,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Foundation IOBluetooth;
   };
 
-  wireguard-go = callPackage ../tools/networking/wireguard-go { };
-
   wring = nodePackages.wring;
 
   wyrd = callPackage ../tools/misc/wyrd {
