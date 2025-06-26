From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] picocrypt-cli: `rec` -> `finalAttrs`
Date: Thu, 26 Jun 2025 08:24:31 +0000
Message-ID: <420161.patch.9fc8f3c5049c@nixpkgs.nixlore.dev>
In-Reply-To: <420161@nixpkgs.nixlore.dev>
References: <420161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420161/commits/9fc8f3c5049ccd1e5bcab95081da7b35ea42b979
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picocrypt-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pi/picocrypt-cli/package.nix b/pkgs/by-name/pi/picocrypt-cli/package.nix
index 58f369a4bc26..0fb4824fde84 100644
--- a/pkgs/by-name/pi/picocrypt-cli/package.nix
+++ b/pkgs/by-name/pi/picocrypt-cli/package.nix
@@ -4,18 +4,18 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "picocrypt-cli";
   version = "1.48";
 
   src = fetchFromGitHub {
     owner = "Picocrypt";
     repo = "CLI";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-A/04tuDwB2nAGWOWNEPt87lwAR/5Co/IjjV7xIcRxUo=";
   };
 
-  sourceRoot = "${src.name}/picocrypt";
+  sourceRoot = "${finalAttrs.src.name}/picocrypt";
   vendorHash = "sha256-iVbfvV3BqK40uU9kQaqgIsHmX8i7w1M1MIxnknDP6AM=";
 
   ldflags = [
@@ -32,4 +32,4 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [ arthsmn ];
     mainProgram = "picocrypt";
   };
-}
+})
