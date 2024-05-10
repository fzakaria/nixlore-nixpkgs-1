From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [WIP] czkawka: try to fix build on darwin
Date: Fri, 10 May 2024 15:31:58 +0000
Message-ID: <310618.patch.ea3621571128@nixpkgs.nixlore.dev>
In-Reply-To: <310618@nixpkgs.nixlore.dev>
References: <310618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310618/commits/ea36215711284334bcc3f902b1a9e9ff18a55c10
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cz/czkawka/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cz/czkawka/package.nix b/pkgs/by-name/cz/czkawka/package.nix
index 301784a8c654..c43baea8427d 100644
--- a/pkgs/by-name/cz/czkawka/package.nix
+++ b/pkgs/by-name/cz/czkawka/package.nix
@@ -45,9 +45,18 @@ rustPlatform.buildRustPackage {
     glib
     gtk4
     pango
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin (with darwin.apple_sdk.frameworks; [
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin (with darwin.apple_sdk_11_0.frameworks; [
+    AppKit # NSPasteboardTypeURL needs SDK version 11.0 (macOS 10.13+)
+    ApplicationServices
+    #Carbon # TODO: uncomment
+    CoreData
+    CoreFoundation
+    CoreGraphics
+    CoreText
+    CoreVideo
     Foundation
-    AppKit
+    QuartzCore
+    OpenGL
   ]);
 
   nativeCheckInputs = [
