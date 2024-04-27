From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/31] poop: migrate to by-name
Date: Sat, 27 Apr 2024 17:23:08 +0000
Message-ID: <307268.patch.d7f9bd53f549@nixpkgs.nixlore.dev>
In-Reply-To: <307268@nixpkgs.nixlore.dev>
References: <307268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307268/commits/d7f9bd53f5493753b4284a5978bfb93438587d07
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poop/package.nix | 48 ++++++++++++++++++++++++++++++++
 pkgs/tools/misc/poop/default.nix | 48 --------------------------------
 pkgs/top-level/all-packages.nix  |  2 +-
 3 files changed, 49 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/po/poop/package.nix
 delete mode 100644 pkgs/tools/misc/poop/default.nix

diff --git a/pkgs/by-name/po/poop/package.nix b/pkgs/by-name/po/poop/package.nix
new file mode 100644
index 000000000000..9ebd98f0fac3
--- /dev/null
+++ b/pkgs/by-name/po/poop/package.nix
@@ -0,0 +1,48 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, zig
+}:
+
+stdenv.mkDerivation rec {
+  pname = "poop";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "andrewrk";
+    repo = "poop";
+    rev = version;
+    hash = "sha256-ekZpulQ1NpEOCG9KU2I4O0NL8mD+CC7bKF0tZbl7vHo=";
+  };
+
+  # fix compilation with zig 0.11
+  patches = [
+    # https://github.com/andrewrk/poop/pull/41
+    (fetchpatch {
+      name = "update-to-zig-0-11-0.patch";
+      url = "https://github.com/andrewrk/poop/commit/15c794d9dea91570485104cda26346f2ae5c9365.patch";
+      hash = "sha256-iv3IuYIDPzs98wiTXcO0igngaRRdQnASvzA4bYET54c=";
+    })
+    # https://github.com/andrewrk/poop/pull/36
+    (fetchpatch {
+      name = "update-zig-to-latest-0-11-0-dev-3883-7166407d8.patch";
+      url = "https://github.com/andrewrk/poop/commit/b1ca37c0cf637e9bbbf24cd243bafaedf02fa8c7.patch";
+      hash = "sha256-/j2zqi0Q2Pl7ZL+4GflwD/MnqcKScT/1SdYJAQ3o4bU=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    zig.hook
+  ];
+
+  meta = with lib; {
+    description = "Compare the performance of multiple commands with a colorful terminal user interface";
+    homepage = "https://github.com/andrewrk/poop";
+    changelog = "https://github.com/andrewrk/poop/releases/tag/${src.rev}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ figsoda ];
+    platforms = platforms.linux;
+    mainProgram = "poop";
+  };
+}
diff --git a/pkgs/tools/misc/poop/default.nix b/pkgs/tools/misc/poop/default.nix
deleted file mode 100644
index 9ebd98f0fac3..000000000000
--- a/pkgs/tools/misc/poop/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchpatch
-, zig
-}:
-
-stdenv.mkDerivation rec {
-  pname = "poop";
-  version = "0.4.0";
-
-  src = fetchFromGitHub {
-    owner = "andrewrk";
-    repo = "poop";
-    rev = version;
-    hash = "sha256-ekZpulQ1NpEOCG9KU2I4O0NL8mD+CC7bKF0tZbl7vHo=";
-  };
-
-  # fix compilation with zig 0.11
-  patches = [
-    # https://github.com/andrewrk/poop/pull/41
-    (fetchpatch {
-      name = "update-to-zig-0-11-0.patch";
-      url = "https://github.com/andrewrk/poop/commit/15c794d9dea91570485104cda26346f2ae5c9365.patch";
-      hash = "sha256-iv3IuYIDPzs98wiTXcO0igngaRRdQnASvzA4bYET54c=";
-    })
-    # https://github.com/andrewrk/poop/pull/36
-    (fetchpatch {
-      name = "update-zig-to-latest-0-11-0-dev-3883-7166407d8.patch";
-      url = "https://github.com/andrewrk/poop/commit/b1ca37c0cf637e9bbbf24cd243bafaedf02fa8c7.patch";
-      hash = "sha256-/j2zqi0Q2Pl7ZL+4GflwD/MnqcKScT/1SdYJAQ3o4bU=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    zig.hook
-  ];
-
-  meta = with lib; {
-    description = "Compare the performance of multiple commands with a colorful terminal user interface";
-    homepage = "https://github.com/andrewrk/poop";
-    changelog = "https://github.com/andrewrk/poop/releases/tag/${src.rev}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ figsoda ];
-    platforms = platforms.linux;
-    mainProgram = "poop";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 960567e4e492..32d10d73ad77 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3104,7 +3104,7 @@ with pkgs;
 
   pikchr = callPackage ../tools/graphics/pikchr { };
 
-  poop = callPackage ../tools/misc/poop {
+  poop = callPackage ../by-name/po/poop/package.nix {
     zig = zig_0_11;
   };
 
