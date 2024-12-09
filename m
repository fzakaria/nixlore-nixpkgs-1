From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencv-gtk: init
Date: Mon, 09 Dec 2024 04:59:34 +0000
Message-ID: <363459.patch.b7d042a21e45@nixpkgs.nixlore.dev>
In-Reply-To: <363459@nixpkgs.nixlore.dev>
References: <363459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363459/commits/b7d042a21e45c58bf51492c30af11d883fd66625
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6743c8d357fc..30b971cd7eb6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10398,6 +10398,12 @@ with pkgs;
 
   opencv = opencv4;
 
+  opencv-gtk = (opencv.override {
+    enableGtk3 = true;
+  }).overrideAttrs (finalAttrs: {
+    meta.platforms = lib.subtractLists lib.platforms.darwin finalAttrs.meta.platforms;
+  });
+
   openexr = openexr_2;
   openexr_2 = callPackage ../development/libraries/openexr { };
   openexr_3 = callPackage ../development/libraries/openexr/3.nix { };
