From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] yq: migrate to by-name
Date: Wed, 13 Mar 2024 02:04:20 +0000
Message-ID: <295499.patch.08624e8e5ceb@nixpkgs.nixlore.dev>
In-Reply-To: <295499@nixpkgs.nixlore.dev>
References: <295499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295499/commits/08624e8e5ceb517ede8744902365ae7a8151fefc
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yq/yq/package.nix  | 4 ++++
 pkgs/top-level/all-packages.nix | 2 --
 2 files changed, 4 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/yq/yq/package.nix

diff --git a/pkgs/by-name/yq/yq/package.nix b/pkgs/by-name/yq/yq/package.nix
new file mode 100644
index 000000000000..25ba7fdd632d
--- /dev/null
+++ b/pkgs/by-name/yq/yq/package.nix
@@ -0,0 +1,4 @@
+{ python3Packages }:
+
+with python3Packages;
+toPythonApplication yq
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2715f9dd356e..572dc0af711a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20076,8 +20076,6 @@ with pkgs;
 
   yodl = callPackage ../development/tools/misc/yodl { };
 
-  yq = python3.pkgs.toPythonApplication python3.pkgs.yq;
-
   yq-go = callPackage ../development/tools/yq-go { };
 
   ytt = callPackage ../development/tools/ytt { };
