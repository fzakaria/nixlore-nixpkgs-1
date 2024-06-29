From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mindustry: fix build failure
Date: Sat, 29 Jun 2024 14:35:43 +0000
Message-ID: <323389.patch.8c47c54cdeb3@nixpkgs.nixlore.dev>
In-Reply-To: <323389@nixpkgs.nixlore.dev>
References: <323389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323389/commits/8c47c54cdeb398f3bc323f6bd9577a89ecde2f5d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> arraycopy: element type mismatch: can not cast one of the elements of java.lang.Object[] to the type of the destination array, java.lang.String
---
 pkgs/top-level/all-packages.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 28f987a534bc..3103a75ae57e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36711,12 +36711,13 @@ with pkgs;
 
   methane = callPackage ../games/methane { };
 
-  mindustry = callPackage ../games/mindustry { };
-  mindustry-wayland = callPackage ../games/mindustry {
+  mindustry = callPackage ../games/mindustry {
+    gradle = gradle_7;
+  };
+  mindustry-wayland = mindustry.override {
     enableWayland = true;
   };
-
-  mindustry-server = callPackage ../games/mindustry {
+  mindustry-server = mindustry.override {
     enableClient = false;
     enableServer = true;
   };
