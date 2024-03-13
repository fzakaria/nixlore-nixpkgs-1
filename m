From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/21] gawd: migrate to by-name
Date: Wed, 13 Mar 2024 02:04:16 +0000
Message-ID: <295499.patch.637bf0162f3f@nixpkgs.nixlore.dev>
In-Reply-To: <295499@nixpkgs.nixlore.dev>
References: <295499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295499/commits/637bf0162f3febcbbb68baed7f2fd032cf3a1832
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gawd/package.nix | 4 ++++
 pkgs/top-level/all-packages.nix  | 2 --
 2 files changed, 4 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ga/gawd/package.nix

diff --git a/pkgs/by-name/ga/gawd/package.nix b/pkgs/by-name/ga/gawd/package.nix
new file mode 100644
index 000000000000..a51d61fc07a3
--- /dev/null
+++ b/pkgs/by-name/ga/gawd/package.nix
@@ -0,0 +1,4 @@
+{ python3Packages }:
+
+with python3Packages;
+toPythonApplication gawd
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e8f04b2eec8..f8b7028e1d34 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8354,8 +8354,6 @@ with pkgs;
 
   gauge = callPackage ../development/tools/gauge { };
 
-  gawd = python3Packages.toPythonApplication python3Packages.gawd;
-
   gawk = callPackage ../tools/text/gawk {
     inherit (darwin) locale;
   };
