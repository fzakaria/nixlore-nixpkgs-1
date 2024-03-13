From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] duden: migrate to by-name
Date: Wed, 13 Mar 2024 02:04:15 +0000
Message-ID: <295499.patch.6110be98a989@nixpkgs.nixlore.dev>
In-Reply-To: <295499@nixpkgs.nixlore.dev>
References: <295499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295499/commits/6110be98a98941a8576f98fccbf9e6dcfcc7d5de
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duden/package.nix | 4 ++++
 pkgs/top-level/all-packages.nix   | 2 --
 2 files changed, 4 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/du/duden/package.nix

diff --git a/pkgs/by-name/du/duden/package.nix b/pkgs/by-name/du/duden/package.nix
new file mode 100644
index 000000000000..2977738c4975
--- /dev/null
+++ b/pkgs/by-name/du/duden/package.nix
@@ -0,0 +1,4 @@
+{ python3Packages }:
+
+with python3Packages;
+toPythonApplication duden
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0463d672ebf3..3e8f04b2eec8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41278,8 +41278,6 @@ with pkgs;
 
   udict = callPackage ../applications/misc/udict { };
 
-  duden = python3Packages.toPythonApplication python3Packages.duden;
-
   zf = callPackage ../tools/misc/zf { };
 
   isolate = callPackage ../tools/security/isolate { };
