From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] juicefs: move to by-name
Date: Sun, 15 Dec 2024 05:00:14 +0000
Message-ID: <365297.patch.eff9efed9b83@nixpkgs.nixlore.dev>
In-Reply-To: <365297@nixpkgs.nixlore.dev>
References: <365297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365297/commits/eff9efed9b8382167c8e7d2ef8d1657c66376dc2
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/juicefs/package.nix        | 40 ++++++++++++++++++++++
 pkgs/tools/filesystems/juicefs/default.nix | 40 ----------------------
 pkgs/top-level/all-packages.nix            |  4 ---
 3 files changed, 40 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/ju/juicefs/package.nix
 delete mode 100644 pkgs/tools/filesystems/juicefs/default.nix

diff --git a/pkgs/by-name/ju/juicefs/package.nix b/pkgs/by-name/ju/juicefs/package.nix
new file mode 100644
index 000000000000..17e20bdcc2af
--- /dev/null
+++ b/pkgs/by-name/ju/juicefs/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "juicefs";
+  version = "1.2.2";
+
+  src = fetchFromGitHub {
+    owner = "juicedata";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-DQ3JdP1HKWORPkcP4HJ32eg6aaockZfG+FQhBJnZCFQ=";
+  };
+
+  vendorHash = "sha256-fHmLTAn4W8KMtZ1Ov4gBQTUpzHqQnipGSQs5hr1MD3w=";
+
+  excludedPackages = [ "sdk/java/libjfs" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/juicedata/juicefs/pkg/version.version=${version}"
+  ];
+
+  doCheck = false; # requires network access
+
+  postInstall = ''
+    ln -s $out/bin/juicefs $out/bin/mount.juicefs
+  '';
+
+  meta = with lib; {
+    description = "Distributed POSIX file system built on top of Redis and S3";
+    homepage = "https://www.juicefs.com/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ dit7ya ];
+  };
+}
diff --git a/pkgs/tools/filesystems/juicefs/default.nix b/pkgs/tools/filesystems/juicefs/default.nix
deleted file mode 100644
index 17e20bdcc2af..000000000000
--- a/pkgs/tools/filesystems/juicefs/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "juicefs";
-  version = "1.2.2";
-
-  src = fetchFromGitHub {
-    owner = "juicedata";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-DQ3JdP1HKWORPkcP4HJ32eg6aaockZfG+FQhBJnZCFQ=";
-  };
-
-  vendorHash = "sha256-fHmLTAn4W8KMtZ1Ov4gBQTUpzHqQnipGSQs5hr1MD3w=";
-
-  excludedPackages = [ "sdk/java/libjfs" ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/juicedata/juicefs/pkg/version.version=${version}"
-  ];
-
-  doCheck = false; # requires network access
-
-  postInstall = ''
-    ln -s $out/bin/juicefs $out/bin/mount.juicefs
-  '';
-
-  meta = with lib; {
-    description = "Distributed POSIX file system built on top of Redis and S3";
-    homepage = "https://www.juicefs.com/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ dit7ya ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e2ba978dc202..6743c8d357fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3904,10 +3904,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) AppKit;
   };
 
-  juicefs = callPackage ../tools/filesystems/juicefs {
-    buildGoModule = buildGo122Module;
-  };
-
   jogl = callPackage ../by-name/jo/jogl/package.nix {
     stdenv = if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64 then overrideSDK stdenv "11.0" else stdenv;
   };
