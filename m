From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] circus: migrate to by-name
Date: Wed, 13 Mar 2024 02:04:13 +0000
Message-ID: <295499.patch.f32c954ea8f0@nixpkgs.nixlore.dev>
In-Reply-To: <295499@nixpkgs.nixlore.dev>
References: <295499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295499/commits/f32c954ea8f056eca5413ae0fe762fe6ab147903
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/circus/package.nix | 4 ++++
 pkgs/top-level/all-packages.nix    | 8 ++++++--
 2 files changed, 10 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ci/circus/package.nix

diff --git a/pkgs/by-name/ci/circus/package.nix b/pkgs/by-name/ci/circus/package.nix
new file mode 100644
index 000000000000..078d107198af
--- /dev/null
+++ b/pkgs/by-name/ci/circus/package.nix
@@ -0,0 +1,4 @@
+{ python3Packages }:
+
+with python3Packages;
+toPythonApplication circus
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cedbc2535379..d49d5a542419 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -259,6 +259,12 @@ with pkgs;
 
   anime-downloader = callPackage ../applications/video/anime-downloader { };
 
+  ### TO-PYTHON-APPLICATION
+
+  circus = callPackage ../by-name/ci/circus/package.nix {
+    python3Packages = python310Packages;
+  };
+
   aocd = with python3Packages; toPythonApplication aocd;
 
   aesfix = callPackage ../tools/security/aesfix { };
@@ -6759,8 +6765,6 @@ with pkgs;
 
   circleci-cli = callPackage ../development/tools/misc/circleci-cli { };
 
-  circus = with python310Packages; toPythonApplication circus;
-
   cirrus-cli = callPackage ../development/tools/continuous-integration/cirrus-cli { };
 
   cirrusgo = callPackage ../tools/security/cirrusgo { };
