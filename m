From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alacritty-themes: use `sparseCheckout`
Date: Sat, 28 Dec 2024 20:48:18 +0000
Message-ID: <368922.patch.e0f4986b3467@nixpkgs.nixlore.dev>
In-Reply-To: <368922@nixpkgs.nixlore.dev>
References: <368922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368922/commits/e0f4986b3467bd32ea0a08a08fb44ca2e0fe6901
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids fetching 37 MiB (and counting) of images.
---
 pkgs/by-name/al/alacritty-theme/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alacritty-theme/package.nix b/pkgs/by-name/al/alacritty-theme/package.nix
index de636003d877..ce19ef025fff 100644
--- a/pkgs/by-name/al/alacritty-theme/package.nix
+++ b/pkgs/by-name/al/alacritty-theme/package.nix
@@ -14,7 +14,8 @@ stdenvNoCC.mkDerivation (self: {
     owner = "alacritty";
     repo = "alacritty-theme";
     rev = "95a7d695605863ede5b7430eb80d9e80f5f504bc";
-    hash = "sha256-D37MQtNS20ESny5UhW1u6ELo9czP4l+q0S8neH7Wdbc=";
+    hash = "sha256-IsUIfoacXJYilTPQBKXnDEuyQCt9ofBMJ8UZ1McFwXM=";
+    sparseCheckout = [ "themes" ];
   };
 
   dontConfigure = true;
