From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] f2: use finalAttrs
Date: Thu, 15 May 2025 05:40:15 +0000
Message-ID: <407252.patch.74453f2ad0db@nixpkgs.nixlore.dev>
In-Reply-To: <407252@nixpkgs.nixlore.dev>
References: <407252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407252/commits/74453f2ad0db29bc0de66513176fa879ce2c1d27
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/f2/f2/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/f2/f2/package.nix b/pkgs/by-name/f2/f2/package.nix
index 7edb67520c2f..4877de55a658 100644
--- a/pkgs/by-name/f2/f2/package.nix
+++ b/pkgs/by-name/f2/f2/package.nix
@@ -4,14 +4,14 @@
   buildGoModule,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "f2";
   version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "ayoisaiah";
     repo = "f2";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-hl4giLTQtqJiPseiTzWPtksEYlyQpE1UOC7JMUF9v4Y=";
   };
 
@@ -20,7 +20,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X=github.com/ayoisaiah/f2/v2/app.VersionString=${version}"
+    "-X=github.com/ayoisaiah/f2/v2/app.VersionString=${finalAttrs.version}"
   ];
 
   # has no tests
@@ -33,4 +33,4 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [ zendo ];
     mainProgram = "f2";
   };
-}
+})
