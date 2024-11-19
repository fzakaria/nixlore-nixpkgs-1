From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] fb303: move to `pkgs/by-name`
Date: Tue, 19 Nov 2024 15:14:51 +0000
Message-ID: <357299.patch.219a361956c5@nixpkgs.nixlore.dev>
In-Reply-To: <357299@nixpkgs.nixlore.dev>
References: <357299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357299/commits/219a361956c514f22379725499d90646dbf9d293
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit be97ac3fe63710b41b15a95fb7aff75fb1627f00)
---
 pkgs/by-name/fb/fb303/package.nix            | 53 ++++++++++++++++++++
 pkgs/development/libraries/fb303/default.nix | 53 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 53 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/fb/fb303/package.nix
 delete mode 100644 pkgs/development/libraries/fb303/default.nix

diff --git a/pkgs/by-name/fb/fb303/package.nix b/pkgs/by-name/fb/fb303/package.nix
new file mode 100644
index 000000000000..14353bc4b5ee
--- /dev/null
+++ b/pkgs/by-name/fb/fb303/package.nix
@@ -0,0 +1,53 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  fbthrift,
+  fizz,
+  folly,
+  glog,
+  python3,
+  wangle,
+  apple-sdk_11,
+  darwinMinVersionHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fb303";
+  version = "2024.03.11.00";
+
+  src = fetchFromGitHub {
+    owner = "facebook";
+    repo = "fb303";
+    rev = "v${version}";
+    sha256 = "sha256-Jtztb8CTqvRdRjUa3jaouP5PFAwoM4rKLIfgvOyXUIg=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  cmakeFlags = [
+    "-DPYTHON_EXTENSIONS=OFF"
+  ];
+
+  buildInputs =
+    [
+      fbthrift
+      fizz
+      folly
+      glog
+      python3
+      wangle
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk_11
+      (darwinMinVersionHook "11.0")
+    ];
+
+  meta = with lib; {
+    description = "Base Thrift service and a common set of functionality for querying stats, options, and other information from a service";
+    homepage = "https://github.com/facebook/fb303";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ kylesferrazza ];
+  };
+}
diff --git a/pkgs/development/libraries/fb303/default.nix b/pkgs/development/libraries/fb303/default.nix
deleted file mode 100644
index 14353bc4b5ee..000000000000
--- a/pkgs/development/libraries/fb303/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  fbthrift,
-  fizz,
-  folly,
-  glog,
-  python3,
-  wangle,
-  apple-sdk_11,
-  darwinMinVersionHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fb303";
-  version = "2024.03.11.00";
-
-  src = fetchFromGitHub {
-    owner = "facebook";
-    repo = "fb303";
-    rev = "v${version}";
-    sha256 = "sha256-Jtztb8CTqvRdRjUa3jaouP5PFAwoM4rKLIfgvOyXUIg=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  cmakeFlags = [
-    "-DPYTHON_EXTENSIONS=OFF"
-  ];
-
-  buildInputs =
-    [
-      fbthrift
-      fizz
-      folly
-      glog
-      python3
-      wangle
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      apple-sdk_11
-      (darwinMinVersionHook "11.0")
-    ];
-
-  meta = with lib; {
-    description = "Base Thrift service and a common set of functionality for querying stats, options, and other information from a service";
-    homepage = "https://github.com/facebook/fb303";
-    license = licenses.asl20;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ kylesferrazza ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index db94b7f0e185..54ff07d035db 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9175,8 +9175,6 @@ with pkgs;
     autoreconfHook = buildPackages.autoreconfHook269;
   };
 
-  fb303 = callPackage ../development/libraries/fb303 { };
-
   inherit (callPackage ../development/libraries/ffmpeg { })
     ffmpeg_4
     ffmpeg_4-headless
