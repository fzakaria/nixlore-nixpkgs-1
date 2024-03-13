From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] beancount: migrate to by-name
Date: Wed, 13 Mar 2024 02:04:26 +0000
Message-ID: <295499.patch.a825f12e14ef@nixpkgs.nixlore.dev>
In-Reply-To: <295499@nixpkgs.nixlore.dev>
References: <295499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295499/commits/a825f12e14ef4232f8a3f53f6de7894d3f554884
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beancount/package.nix | 4 ++++
 pkgs/top-level/all-packages.nix       | 2 --
 2 files changed, 4 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/be/beancount/package.nix

diff --git a/pkgs/by-name/be/beancount/package.nix b/pkgs/by-name/be/beancount/package.nix
new file mode 100644
index 000000000000..8c3a3d025328
--- /dev/null
+++ b/pkgs/by-name/be/beancount/package.nix
@@ -0,0 +1,4 @@
+{ python3Packages }:
+
+with python3Packages;
+toPythonApplication beancount
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ae8c567256c..9e8c7de774b3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36444,8 +36444,6 @@ with pkgs;
 
   scaleway-cli = callPackage ../tools/admin/scaleway-cli { };
 
-  beancount = with python3.pkgs; toPythonApplication beancount;
-
   bean-add = callPackage ../applications/office/beancount/bean-add.nix { };
 
   bench = haskell.lib.compose.justStaticExecutables haskellPackages.bench;
