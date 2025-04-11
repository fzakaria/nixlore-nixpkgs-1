From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] jj: use finalAttrs
Date: Fri, 11 Apr 2025 11:06:50 +0000
Message-ID: <397910.patch.51af7d609d52@nixpkgs.nixlore.dev>
In-Reply-To: <397910@nixpkgs.nixlore.dev>
References: <397910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397910/commits/51af7d609d523cd13fac12fb80a528e2fda5f10b
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/jj/jj/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/jj/jj/package.nix b/pkgs/by-name/jj/jj/package.nix
index a9def5cf35d5..045338e45112 100644
--- a/pkgs/by-name/jj/jj/package.nix
+++ b/pkgs/by-name/jj/jj/package.nix
@@ -8,14 +8,14 @@
   runCommand,
   jj,
 }:
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "jj";
   version = "1.9.2";
 
   src = fetchFromGitHub {
     owner = "tidwall";
     repo = "jj";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-Yijap5ZghTBe1ahkQgjjxuo++SriJWXgRqrNXIVQ0os=";
   };
 
@@ -28,7 +28,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X main.version=${version}"
+    "-X main.version=${finalAttrs.version}"
   ];
 
   passthru = {
@@ -71,4 +71,4 @@ buildGoModule rec {
     mainProgram = "jj";
     maintainers = with maintainers; [ katexochen ];
   };
-}
+})
