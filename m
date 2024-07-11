From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sssd: fix broken
Date: Thu, 11 Jul 2024 03:01:20 +0000
Message-ID: <326239.patch.fb120a9cfe7d@nixpkgs.nixlore.dev>
In-Reply-To: <326239@nixpkgs.nixlore.dev>
References: <326239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326239/commits/fb120a9cfe7dd563f37d27c59b6f84bf181168b2
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d48e0156367b..c50a6e43eea4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14022,6 +14022,7 @@ with pkgs;
 
   sssd = callPackage ../os-specific/linux/sssd {
     inherit (perlPackages) Po4a;
+    python3 = python311;
   };
 
   sentry-cli = callPackage ../development/tools/sentry-cli {
