From: "Richard Palethorpe" <io@richiejp.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipreqs: Pin to python311 because of nose.
Date: Wed, 17 Jul 2024 14:45:23 +0000
Message-ID: <327937.patch.244b22c32097@nixpkgs.nixlore.dev>
In-Reply-To: <327937@nixpkgs.nixlore.dev>
References: <327937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327937/commits/244b22c3209784df0079f50f2d33a0f924194bed
X-GitHub-Login: richiejp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nose 1.3.7 not supported for 3.12. Also it is not clear to me that
pipreqs 0.4.13 supports Python 3.12 in general. Version 0.5.0 of
pipreqs exists, but still appears to use nose.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 25eddfb2b7ec..86d722cf14f3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11655,7 +11655,7 @@ with pkgs;
 
   pipr = callPackage ../applications/misc/pipr { };
 
-  pipreqs = callPackage ../tools/misc/pipreqs { };
+  pipreqs = callPackage ../tools/misc/pipreqs { python3 = python311; };
 
   pius = callPackage ../tools/security/pius { };
 
