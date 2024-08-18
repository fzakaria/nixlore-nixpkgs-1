From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] cowsay: remove nested with from meta.maintainers
Date: Sun, 18 Aug 2024 03:13:50 +0000
Message-ID: <335500.patch.46390f791436@nixpkgs.nixlore.dev>
In-Reply-To: <335500@nixpkgs.nixlore.dev>
References: <335500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335500/commits/46390f79143642969e6d3850e695404b74c6be75
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Also, use a static changelog link.
- Further, inherit platforms from perl
---
 pkgs/by-name/co/cowsay/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/co/cowsay/package.nix b/pkgs/by-name/co/cowsay/package.nix
index ba57e74e9b7b..234dad4038bf 100644
--- a/pkgs/by-name/co/cowsay/package.nix
+++ b/pkgs/by-name/co/cowsay/package.nix
@@ -43,13 +43,13 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
-  meta = with lib; {
-    description = "Program which generates ASCII pictures of a cow with a message";
+  meta = {
     homepage = "https://cowsay.diamonds";
-    changelog = "https://github.com/cowsay-org/cowsay/releases/tag/v${finalAttrs.version}";
-    license = licenses.gpl3Only;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ anthonyroussel ];
+    description = "Program which generates ASCII pictures of a cow with a message";
+    changelog = "https://github.com/cowsay-org/cowsay/blob/main/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
     mainProgram = "cowsay";
+    maintainers = with lib.maintainers; [ anthonyroussel ];
+    inherit (perl.meta) platforms;
   };
 })
