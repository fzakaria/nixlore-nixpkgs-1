From: "Celio Grand" <celiogrand@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tuxguitar: nixfmt
Date: Thu, 21 Nov 2024 12:55:05 +0000
Message-ID: <357890.patch.2be0074b2407@nixpkgs.nixlore.dev>
In-Reply-To: <357890@nixpkgs.nixlore.dev>
References: <357890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357890/commits/2be0074b24073838f1df8013e26c0b465ba2e125
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 63b1496a2ce377644f1efbf2e462790d93bb225f)
---
 pkgs/by-name/tu/tuxguitar/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
index abbc7dfd9662..a393c1a85d7c 100644
--- a/pkgs/by-name/tu/tuxguitar/package.nix
+++ b/pkgs/by-name/tu/tuxguitar/package.nix
@@ -44,7 +44,12 @@ stdenv.mkDerivation (finalAttrs: {
   postFixup = ''
     wrapProgram $out/bin/tuxguitar \
       "''${gappsWrapperArgs[@]}" \
-      --prefix PATH : ${lib.makeBinPath [ jre which ]} \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          jre
+          which
+        ]
+      } \
       --prefix LD_LIBRARY_PATH : "$out/lib/:${
         lib.makeLibraryPath [
           swt
