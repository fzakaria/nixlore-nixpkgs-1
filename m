From: "ok-nick" <nick.libraries@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] docs: document unpacking behavior + typos
Date: Fri, 29 Dec 2023 07:34:19 +0000
Message-ID: <277481.patch.df993bb5b618@nixpkgs.nixlore.dev>
In-Reply-To: <277481@nixpkgs.nixlore.dev>
References: <277481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277481/commits/df993bb5b6189462555e06e01d80cd98a4bd07c7
X-GitHub-Login: ok-nick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/linearmouse/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/linearmouse/default.nix b/pkgs/os-specific/darwin/linearmouse/default.nix
index ded58ebff0b0..e02aa2fa4365 100644
--- a/pkgs/os-specific/darwin/linearmouse/default.nix
+++ b/pkgs/os-specific/darwin/linearmouse/default.nix
@@ -10,6 +10,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   sourceRoot = "LinearMouse.app";
 
+  # `undmg` doesn't support unpacking APFS dmgs, so we use some of the macOS built-ins to do it for us.
   # https://discourse.nixos.org/t/help-with-error-only-hfs-file-systems-are-supported-on-ventura/25873
   unpackCmd = ''
     echo "File to unpack: $curSrc"
@@ -40,10 +41,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "The mouse and trackpad utility for Mac.";
+    description = "The mouse and trackpad utility for Mac";
     homepage = "https://github.com/linearmouse/linearmouse";
     license = lib.licenses.mit;
-    mainProgram = "linearmouse";
+    mainProgram = "LinearMouse";
     maintainers = [];
     platforms = lib.platforms.darwin;
   };
