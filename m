From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/32] dart: ffigen: Add package override
Date: Wed, 25 Oct 2023 13:49:39 +0000
Message-ID: <263345.patch.9f3ae29eca3f@nixpkgs.nixlore.dev>
In-Reply-To: <263345@nixpkgs.nixlore.dev>
References: <263345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263345/commits/9f3ae29eca3f8dfda4b6066083813562dbf61220
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/dart/package-overrides/default.nix   |  1 +
 .../dart/package-overrides/ffigen/default.nix      | 14 ++++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/compilers/dart/package-overrides/ffigen/default.nix

diff --git a/pkgs/development/compilers/dart/package-overrides/default.nix b/pkgs/development/compilers/dart/package-overrides/default.nix
index e015d423a1ca..e0467b3987ef 100644
--- a/pkgs/development/compilers/dart/package-overrides/default.nix
+++ b/pkgs/development/compilers/dart/package-overrides/default.nix
@@ -1,6 +1,7 @@
 { callPackage }:
 
 {
+  ffigen = callPackage ./ffigen { };
   flutter_secure_storage_linux = callPackage ./flutter-secure-storage-linux { };
   handy_window = callPackage ./handy-window { };
   matrix = callPackage ./matrix { };
diff --git a/pkgs/development/compilers/dart/package-overrides/ffigen/default.nix b/pkgs/development/compilers/dart/package-overrides/ffigen/default.nix
new file mode 100644
index 000000000000..e855cb49f0ad
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-overrides/ffigen/default.nix
@@ -0,0 +1,14 @@
+{ lib
+, llvmPackages
+}:
+
+{ ... }:
+
+{ FFIGEN_COMPILER_OPTS ? ""
+, ...
+}:
+
+{
+  FFIGEN_LIBCLANG = lib.getLib llvmPackages.libclang;
+  FFIGEN_COMPILER_OPTS = "-I${FFIGEN_COMPILER_OPTS} ${llvmPackages.clang}/resource-root/include -I${lib.makeSearchPathOutput "dev" "include" [ llvmPackages.clang.libc_dev ]}";
+}
