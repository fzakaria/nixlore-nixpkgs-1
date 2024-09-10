From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gfortran48: remove old implementation
Date: Tue, 10 Sep 2024 21:12:43 +0000
Message-ID: <341100.patch.d366ceeacddc@nixpkgs.nixlore.dev>
In-Reply-To: <341100@nixpkgs.nixlore.dev>
References: <341100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341100/commits/d366ceeacddc66f6bc7e58740c0b1df00c3965e7
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc-4.8.5 was released in June 23, 2015, 9 years ago. It's a branch that
went out of support years ago. Numerous bugs never get backported to
this version.

Let's remove it.
---
 pkgs/by-name/gf/gfortran48/package.nix | 10 ----------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 10 deletions(-)
 delete mode 100644 pkgs/by-name/gf/gfortran48/package.nix

diff --git a/pkgs/by-name/gf/gfortran48/package.nix b/pkgs/by-name/gf/gfortran48/package.nix
deleted file mode 100644
index e31c9d0c6ebd..000000000000
--- a/pkgs/by-name/gf/gfortran48/package.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{ wrapCC, gcc48 }:
-wrapCC (
-  gcc48.cc.override {
-    name = "gfortran";
-    langFortran = true;
-    langCC = false;
-    langC = false;
-    profiledCompiler = false;
-  }
-)
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3ac307ad53b6..a4e0524bab65 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -513,6 +513,7 @@ mapAliases ({
   gcl_2_6_13_pre = throw "'gcl_2_6_13_pre' has been removed in favor of 'gcl'"; # Added 2024-01-11
   geekbench4 = throw "'geekbench4' has been renamed to 'geekbench_4'"; # Added 2023-03-10
   geekbench5 = throw "'geekbench5' has been renamed to 'geekbench_5'"; # Added 2023-03-10
+  gfortran48 = throw "'gfortran48' has been removed from nixpkgs"; # Added 2024-09-10
   ghostwriter = libsForQt5.kdeGear.ghostwriter; # Added 2023-03-18
   go-dependency-manager = throw "'go-dependency-manager' is unmaintained and the go community now uses 'go.mod' mostly instead"; # Added 2023-10-04
   gotktrix = throw "'gotktrix' has been removed, as it was broken and unmaintained"; # Added 2023-12-06
