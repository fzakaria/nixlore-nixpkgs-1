From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] beancount-black: migrate to by-name
Date: Wed, 13 Mar 2024 02:04:25 +0000
Message-ID: <295499.patch.baf35abf5b43@nixpkgs.nixlore.dev>
In-Reply-To: <295499@nixpkgs.nixlore.dev>
References: <295499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295499/commits/baf35abf5b4336d216ca0d9b5b79caabd83b62d7
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beancount-black/package.nix | 4 ++++
 pkgs/top-level/all-packages.nix             | 2 --
 2 files changed, 4 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/be/beancount-black/package.nix

diff --git a/pkgs/by-name/be/beancount-black/package.nix b/pkgs/by-name/be/beancount-black/package.nix
new file mode 100644
index 000000000000..bc5ab1877c27
--- /dev/null
+++ b/pkgs/by-name/be/beancount-black/package.nix
@@ -0,0 +1,4 @@
+{ python3Packages }:
+
+with python3Packages;
+toPythonApplication beancount-black
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6581df2eac70..3ae8c567256c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36446,8 +36446,6 @@ with pkgs;
 
   beancount = with python3.pkgs; toPythonApplication beancount;
 
-  beancount-black = with python3.pkgs; toPythonApplication beancount-black;
-
   bean-add = callPackage ../applications/office/beancount/bean-add.nix { };
 
   bench = haskell.lib.compose.justStaticExecutables haskellPackages.bench;
