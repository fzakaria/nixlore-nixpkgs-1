From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/31] dt: migrate to by-name
Date: Sat, 27 Apr 2024 17:23:03 +0000
Message-ID: <307268.patch.f41efbfe99e5@nixpkgs.nixlore.dev>
In-Reply-To: <307268@nixpkgs.nixlore.dev>
References: <307268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307268/commits/f41efbfe99e55d9cca974d12ac7c08d57de30535
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dt/package.nix  | 45 +++++++++++++++++++++++++++++++++
 pkgs/tools/text/dt/default.nix  | 45 ---------------------------------
 pkgs/top-level/all-packages.nix |  2 +-
 3 files changed, 46 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/dt/dt/package.nix
 delete mode 100644 pkgs/tools/text/dt/default.nix

diff --git a/pkgs/by-name/dt/dt/package.nix b/pkgs/by-name/dt/dt/package.nix
new file mode 100644
index 000000000000..6e3779451a68
--- /dev/null
+++ b/pkgs/by-name/dt/dt/package.nix
@@ -0,0 +1,45 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, testers
+, zig
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dt";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "so-dang-cool";
+    repo = "dt";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-qHfvHf4T0wWnzqp5FfLg7n7te24xc2aMEdTK3Iia8Q0=";
+  };
+
+  nativeBuildInputs = [ zig.hook ];
+
+  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+
+  meta = {
+    homepage = "https://dt.plumbing";
+    description = "Duct tape for your unix pipes";
+    longDescription = ''
+      dt is a utility and programming language. The utility is intended for
+      ergonomic in-the-shell execution. The language is straightforward (in
+      the most literal sense) with a minimal syntax that allows for
+      high-level, higher-order programming.
+
+      It's meant to supplement (not replace!) other tools like awk, sed,
+      xargs, and shell built-ins. Something like the Perl one-liners popular
+      yesteryear, but hopefully easier to read and reason through.
+
+      In short, dt is intended to be generally useful, with zero pretense of
+      elegance.
+    '';
+    changelog = "https://github.com/so-dang-cool/dt/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ booniepepper ];
+    platforms = lib.platforms.unix;
+    mainProgram = "dt";
+  };
+})
diff --git a/pkgs/tools/text/dt/default.nix b/pkgs/tools/text/dt/default.nix
deleted file mode 100644
index 6e3779451a68..000000000000
--- a/pkgs/tools/text/dt/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, testers
-, zig
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "dt";
-  version = "1.3.1";
-
-  src = fetchFromGitHub {
-    owner = "so-dang-cool";
-    repo = "dt";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-qHfvHf4T0wWnzqp5FfLg7n7te24xc2aMEdTK3Iia8Q0=";
-  };
-
-  nativeBuildInputs = [ zig.hook ];
-
-  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
-
-  meta = {
-    homepage = "https://dt.plumbing";
-    description = "Duct tape for your unix pipes";
-    longDescription = ''
-      dt is a utility and programming language. The utility is intended for
-      ergonomic in-the-shell execution. The language is straightforward (in
-      the most literal sense) with a minimal syntax that allows for
-      high-level, higher-order programming.
-
-      It's meant to supplement (not replace!) other tools like awk, sed,
-      xargs, and shell built-ins. Something like the Perl one-liners popular
-      yesteryear, but hopefully easier to read and reason through.
-
-      In short, dt is intended to be generally useful, with zero pretense of
-      elegance.
-    '';
-    changelog = "https://github.com/so-dang-cool/dt/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ booniepepper ];
-    platforms = lib.platforms.unix;
-    mainProgram = "dt";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 939628928d58..d5544a057bc3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -602,7 +602,7 @@ with pkgs;
 
   dsq = callPackage ../tools/misc/dsq { };
 
-  dt = callPackage ../tools/text/dt {
+  dt = callPackage ../by-name/dt/dt/package.nix {
     zig = zig_0_11;
   };
 
