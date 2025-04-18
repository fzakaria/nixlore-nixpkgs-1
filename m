From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bark-server: migrate to finalAttrs
Date: Fri, 18 Apr 2025 19:24:08 +0000
Message-ID: <399828.patch.c81db5475dd7@nixpkgs.nixlore.dev>
In-Reply-To: <399828@nixpkgs.nixlore.dev>
References: <399828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399828/commits/c81db5475dd71278e99d9cf4a587b1e6d1c64ff3
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bark-server/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ba/bark-server/package.nix b/pkgs/by-name/ba/bark-server/package.nix
index 8022dc1851fb..f0ce135c70eb 100644
--- a/pkgs/by-name/ba/bark-server/package.nix
+++ b/pkgs/by-name/ba/bark-server/package.nix
@@ -5,14 +5,14 @@
   versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "bark-server";
   version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "Finb";
     repo = "bark-server";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-c3kMGD4JuLAP/Ms2dJBAl85urvranGGIicTmx4gIhNM=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
@@ -31,7 +31,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X main.version=${version}"
+    "-X main.version=${finalAttrs.version}"
   ];
 
   preBuild = ''
@@ -53,9 +53,9 @@ buildGoModule rec {
   meta = {
     description = "Backend of Bark, an iOS App which allows you to push customed notifications to your iPhone";
     homepage = "https://github.com/Finb/bark-server";
-    changelog = "https://github.com/Finb/bark-server/releases/tag/v${version}";
+    changelog = "https://github.com/Finb/bark-server/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ moraxyc ];
     mainProgram = "bark-server";
   };
-}
+})
