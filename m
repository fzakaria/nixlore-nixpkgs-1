From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imagemagick: move to openexr_3
Date: Wed, 22 Jan 2025 19:51:43 +0000
Message-ID: <375914.patch.fefe7c1c5247@nixpkgs.nixlore.dev>
In-Reply-To: <375914@nixpkgs.nixlore.dev>
References: <375914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375914/commits/fefe7c1c52470074d6629f74b551bdfbea2b1c47
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenEXR 2 is no maintained anymore.

(cherry picked from commit ec1cb63901aa61783746a5fd6cb2de087ab19d9b)
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 35759e1b450b..4c69a176e74b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14521,6 +14521,7 @@ with pkgs;
 
   imagemagick = lowPrio (callPackage ../applications/graphics/ImageMagick {
     inherit (darwin.apple_sdk.frameworks) ApplicationServices Foundation;
+    openexr = openexr_3;
   });
 
   imagemagickBig = lowPrio (imagemagick.override {
