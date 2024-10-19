From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] viewnior: Use x11
Date: Sat, 19 Oct 2024 17:10:53 +0000
Message-ID: <349819.patch.e547a1fe90d2@nixpkgs.nixlore.dev>
In-Reply-To: <349819@nixpkgs.nixlore.dev>
References: <349819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349819/commits/e547a1fe90d236401b1cbd98f1948a46caaab255
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/viewnior/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/graphics/viewnior/default.nix b/pkgs/applications/graphics/viewnior/default.nix
index 8f7b72db2f50..a38c247e7f21 100644
--- a/pkgs/applications/graphics/viewnior/default.nix
+++ b/pkgs/applications/graphics/viewnior/default.nix
@@ -45,6 +45,12 @@ stdenv.mkDerivation rec {
         ];
       }
     }"
+
+    # gtk3 viewnior can be launched in wayland mode and does so by default
+    # but moving around in a zoomed in image doesn't work
+    gappsWrapperArgs+=(
+      --set-default GDK_BACKEND x11
+    )
   '';
 
   meta = with lib; {
