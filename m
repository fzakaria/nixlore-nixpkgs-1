From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openvi: move to pkgs/by-name
Date: Thu, 14 Nov 2024 19:16:31 +0000
Message-ID: <355975.patch.82023ca5f4a9@nixpkgs.nixlore.dev>
In-Reply-To: <355975@nixpkgs.nixlore.dev>
References: <355975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355975/commits/82023ca5f4a9e74db84bf8b2bc09b5e9d42e4345
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 643493f00fb4dc8d8fb60c5a4602aba743e729b6)
---
 pkgs/applications/editors/openvi/default.nix | 39 --------------------
 pkgs/by-name/op/openvi/package.nix           | 39 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 39 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/applications/editors/openvi/default.nix
 create mode 100644 pkgs/by-name/op/openvi/package.nix

diff --git a/pkgs/applications/editors/openvi/default.nix b/pkgs/applications/editors/openvi/default.nix
deleted file mode 100644
index e361e8b4628c..000000000000
--- a/pkgs/applications/editors/openvi/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, ncurses
-, perl
-}:
-
-stdenv.mkDerivation rec {
-  pname = "openvi";
-  version = "7.6.30";
-
-  src = fetchFromGitHub {
-    owner = "johnsonjh";
-    repo = "OpenVi";
-    rev = version;
-    hash = "sha256-P4w/PM9UmHmTzS9+WDK3x3MyZ7OoY2yO/Rx0vRMJuLI=";
-  };
-
-  buildInputs = [ ncurses perl ];
-
-  makeFlags = [
-    "PREFIX=$(out)"
-    # command -p will yield command not found error
-    "PAWK=awk"
-    # silently fail the chown command
-    "IUSGR=$(USER)"
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    homepage = "https://github.com/johnsonjh/OpenVi";
-    description = "Portable OpenBSD vi for UNIX systems";
-    license = licenses.bsd3;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ aleksana ];
-    mainProgram = "ovi";
-  };
-}
diff --git a/pkgs/by-name/op/openvi/package.nix b/pkgs/by-name/op/openvi/package.nix
new file mode 100644
index 000000000000..e361e8b4628c
--- /dev/null
+++ b/pkgs/by-name/op/openvi/package.nix
@@ -0,0 +1,39 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, ncurses
+, perl
+}:
+
+stdenv.mkDerivation rec {
+  pname = "openvi";
+  version = "7.6.30";
+
+  src = fetchFromGitHub {
+    owner = "johnsonjh";
+    repo = "OpenVi";
+    rev = version;
+    hash = "sha256-P4w/PM9UmHmTzS9+WDK3x3MyZ7OoY2yO/Rx0vRMJuLI=";
+  };
+
+  buildInputs = [ ncurses perl ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    # command -p will yield command not found error
+    "PAWK=awk"
+    # silently fail the chown command
+    "IUSGR=$(USER)"
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    homepage = "https://github.com/johnsonjh/OpenVi";
+    description = "Portable OpenBSD vi for UNIX systems";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ aleksana ];
+    mainProgram = "ovi";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5f45b720e1db..3c3f6e686541 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15388,8 +15388,6 @@ with pkgs;
 
   opentx = libsForQt5.callPackage ../applications/misc/opentx { };
 
-  openvi = darwin.apple_sdk_11_0.callPackage ../applications/editors/openvi { };
-
   organicmaps = qt6Packages.callPackage ../applications/misc/organicmaps { };
 
   owofetch = callPackage ../tools/misc/owofetch {
