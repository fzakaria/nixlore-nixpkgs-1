From: =?utf-8?q?=E2=80=AErekc=C3=A4H_nitraM=E2=80=AE?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] quake3-hires: only set pname and leave the rest to the wrapper
Date: Fri, 07 Mar 2025 20:30:57 +0000
Message-ID: <388021.patch.9104fce8d6aa@nixpkgs.nixlore.dev>
In-Reply-To: <388021@nixpkgs.nixlore.dev>
References: <388021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388021/commits/9104fce8d6aa751834940205b5ff640a7b9e13ba
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 82c84d5f22e6..e58f533eb780 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15182,20 +15182,16 @@ with pkgs;
       quake3pointrelease
     ];
   };
-      quake3demodata
-    ];
-  };
-
   quake3demo-hires = quake3wrapper {
-    name = "quake3-demo-${lib.getVersion quake3demodata}";
-    description = "Demo of Quake 3 Arena, a classic first-person shooter";
+    pname = "quake3-demo";
     paks = [
-      quake3pointrelease
       quake3demodata
+      quake3pointrelease
       quake3hires
     ];
   };
 
+
   quake3demodata = callPackage ../games/quake3/content/demo.nix { };
 
   quake3pointrelease = callPackage ../games/quake3/content/pointrelease.nix { };
