From: "LucasFA" <23667494+LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ithc: unstable-2022-06-07 -> 0-unstable-2025-05-27
Date: Tue, 20 May 2025 17:23:54 +0000
Message-ID: <409130.patch.8db4b2ae6af2@nixpkgs.nixlore.dev>
In-Reply-To: <409130@nixpkgs.nixlore.dev>
References: <409130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409130/commits/8db4b2ae6af2a6f1acb6937eb3ba2811ef6362b8
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/quo/ithc-linux/compare/5af2a2213d2f3d944b19ec7ccdb96f16d56adddb...6d53c9c21797df5da975bd27db22bd89ee0cead3

Notably, the following commits purportedly fixes broken builds for
kernel >= 6.10 (until 6.15) and kernels >= 6.15, respectively
https://github.com/quo/ithc-linux/commit/42057e411420831e925892a642e9b23bef974869
https://github.com/quo/ithc-linux/commit/6d53c9c21797df5da975bd27db22bd89ee0cead3

Reverts https://github.com/NixOS/nixpkgs/pull/409131
---
 pkgs/os-specific/linux/ithc/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/ithc/default.nix b/pkgs/os-specific/linux/ithc/default.nix
index 12560bd63e6d..c346f5652282 100644
--- a/pkgs/os-specific/linux/ithc/default.nix
+++ b/pkgs/os-specific/linux/ithc/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ithc";
-  version = "unstable-2022-06-07";
+  version = "0-unstable-2025-05-27";
 
   src = fetchFromGitHub {
     owner = "quo";
     repo = "ithc-linux";
-    rev = "5af2a2213d2f3d944b19ec7ccdb96f16d56adddb";
-    hash = "sha256-p4TooWUOWPfNdePE18ESmRJezPDAl9nLb55LQtkJiSg=";
+    rev = "6d53c9c21797df5da975bd27db22bd89ee0cead3";
+    hash = "sha256-uO+tsCn6LZlAXq1jvqwpFuLluzlWr/auJy9R6Uiv0PE=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
@@ -39,6 +39,6 @@ stdenv.mkDerivation rec {
     license = licenses.publicDomain;
     maintainers = with maintainers; [ aacebedo ];
     platforms = platforms.linux;
-    broken = kernel.kernelOlder "5.9" || kernel.kernelAtLeast "6.10";
+    broken = kernel.kernelOlder "5.9";
   };
 }
