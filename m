From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gqlgenc: use finalAttrs
Date: Tue, 15 Apr 2025 14:28:05 +0000
Message-ID: <398878.patch.c86c553edd03@nixpkgs.nixlore.dev>
In-Reply-To: <398878@nixpkgs.nixlore.dev>
References: <398878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398878/commits/c86c553edd03c945df2ded879fa37ff119eb3579
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gq/gqlgenc/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gq/gqlgenc/package.nix b/pkgs/by-name/gq/gqlgenc/package.nix
index 40977cdcb766..b38a620da2e4 100644
--- a/pkgs/by-name/gq/gqlgenc/package.nix
+++ b/pkgs/by-name/gq/gqlgenc/package.nix
@@ -5,14 +5,14 @@
   versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "gqlgenc";
   version = "0.32.1";
 
   src = fetchFromGitHub {
     owner = "yamashou";
     repo = "gqlgenc";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-AGbE+R3502Igl4/HaN8yvFVJBsKQ6iVff8IEvddJLEo=";
   };
 
@@ -26,7 +26,7 @@ buildGoModule rec {
 
   ldflags = [
     "-X"
-    "main.version=${version}"
+    "main.version=${finalAttrs.version}"
   ];
 
   doInstallCheck = true;
@@ -44,4 +44,4 @@ buildGoModule rec {
     license = licenses.mit;
     maintainers = with maintainers; [ wattmto ];
   };
-}
+})
