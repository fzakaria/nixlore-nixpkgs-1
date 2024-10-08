From: "Cassie Cheung" <me@soopy.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] writefreely: move to pkgs/by-name
Date: Tue, 08 Oct 2024 10:26:35 +0000
Message-ID: <347269.patch.852a489ac7c4@nixpkgs.nixlore.dev>
In-Reply-To: <347269@nixpkgs.nixlore.dev>
References: <347269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347269/commits/852a489ac7c45f12f0caf477214ef9cd8ef6c0a4
X-GitHub-Login: soopyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/writefreely/default.nix | 31 -------------------
 pkgs/by-name/wr/writefreely/package.nix       | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 31 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/applications/misc/writefreely/default.nix
 create mode 100644 pkgs/by-name/wr/writefreely/package.nix

diff --git a/pkgs/applications/misc/writefreely/default.nix b/pkgs/applications/misc/writefreely/default.nix
deleted file mode 100644
index 55d4431a6215..000000000000
--- a/pkgs/applications/misc/writefreely/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, nixosTests }:
-
-buildGoModule rec {
-  pname = "writefreely";
-  version = "0.15.1";
-
-  src = fetchFromGitHub {
-    owner = "writefreely";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-Qr31XSbAckLElD81yxD+K7tngWECQ+wyuESC+biAbyw=";
-  };
-
-  vendorHash = "sha256-HmEh8WmKbdAimvzsAiaXcqSXoU1DJx06+s1EH1JZmwo=";
-
-  ldflags = [ "-s" "-w" "-X github.com/writefreely/writefreely.softwareVer=${version}" ];
-
-  tags = [ "sqlite" ];
-
-  subPackages = [ "cmd/writefreely" ];
-
-  passthru.tests = { inherit (nixosTests) writefreely; };
-
-  meta = with lib; {
-    description = "Build a digital writing community";
-    homepage = "https://github.com/writefreely/writefreely";
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [ soopyc ];
-    mainProgram = "writefreely";
-  };
-}
diff --git a/pkgs/by-name/wr/writefreely/package.nix b/pkgs/by-name/wr/writefreely/package.nix
new file mode 100644
index 000000000000..55d4431a6215
--- /dev/null
+++ b/pkgs/by-name/wr/writefreely/package.nix
@@ -0,0 +1,31 @@
+{ lib, buildGoModule, fetchFromGitHub, nixosTests }:
+
+buildGoModule rec {
+  pname = "writefreely";
+  version = "0.15.1";
+
+  src = fetchFromGitHub {
+    owner = "writefreely";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-Qr31XSbAckLElD81yxD+K7tngWECQ+wyuESC+biAbyw=";
+  };
+
+  vendorHash = "sha256-HmEh8WmKbdAimvzsAiaXcqSXoU1DJx06+s1EH1JZmwo=";
+
+  ldflags = [ "-s" "-w" "-X github.com/writefreely/writefreely.softwareVer=${version}" ];
+
+  tags = [ "sqlite" ];
+
+  subPackages = [ "cmd/writefreely" ];
+
+  passthru.tests = { inherit (nixosTests) writefreely; };
+
+  meta = with lib; {
+    description = "Build a digital writing community";
+    homepage = "https://github.com/writefreely/writefreely";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ soopyc ];
+    mainProgram = "writefreely";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 787f20384e3c..3788e15cc606 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2906,8 +2906,6 @@ with pkgs;
 
   yaft = callPackage ../applications/terminal-emulators/yaft { };
 
-  writefreely = callPackage ../applications/misc/writefreely { };
-
   iqueue = callPackage ../development/libraries/iqueue { };
 
   lifecycled = callPackage ../tools/misc/lifecycled { };
