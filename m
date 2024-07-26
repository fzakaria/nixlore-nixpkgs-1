From: "Malzoro" <bitbunny@skiff.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] shellstorm-qt new package
Date: Fri, 26 Jul 2024 08:49:25 +0000
Message-ID: <330121.patch.fa4fb0d06e71@nixpkgs.nixlore.dev>
In-Reply-To: <330121@nixpkgs.nixlore.dev>
References: <330121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330121/commits/fa4fb0d06e715b0e11245d9de9d586c40a5b2103
X-GitHub-Login: algoatson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/shellstorm-qt/default.nix | 6 +-----
 pkgs/top-level/all-packages.nix               | 2 ++
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/security/shellstorm-qt/default.nix b/pkgs/tools/security/shellstorm-qt/default.nix
index b8b9d3d52f41..7a3ac72a8c0c 100644
--- a/pkgs/tools/security/shellstorm-qt/default.nix
+++ b/pkgs/tools/security/shellstorm-qt/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "algoatson";
     repo = "shellstorm-qt";
-    rev = "c4eb37395e28fe25dd7312c9414d85a160e46457"; # or another commit, tag, or branch
+    rev = "b8bc420773fa08caa7846b75fb388b9fae6cd8ec"; # or another commit, tag, or branch
     sha256 = "sha256-KbdqGVqOz8CLPBOGiC5qsOpLW4Rzoalnsl0l55afJ7s";
   };
 
@@ -23,10 +23,6 @@ stdenv.mkDerivation {
     full
   ];
 
-  # cmakeFlags = [
-  #   "-DCMAKE_BUILD_TYPE=Release"
-  #
-  # ];
   configurePhase = ''
     cd src
     cmake .
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c6e3e52685c6..264f3d546a00 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -766,6 +766,8 @@ with pkgs;
 
   deviceTree = callPackage ../os-specific/linux/device-tree { };
 
+  shellstorm-qt = callPackage ../tools/security/shellstorm-qt { };
+
   enum4linux = callPackage ../tools/security/enum4linux { };
 
   enum4linux-ng = callPackage ../tools/security/enum4linux-ng { };
