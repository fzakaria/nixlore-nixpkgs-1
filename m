From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] emmet-language-server: refactor
Date: Tue, 14 Jan 2025 13:52:44 +0000
Message-ID: <373745.patch.3b44ee97876d@nixpkgs.nixlore.dev>
In-Reply-To: <373745@nixpkgs.nixlore.dev>
References: <373745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373745/commits/3b44ee97876d43c81f7a0f329d53dd89cefd7fa4
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emmet-language-server/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/em/emmet-language-server/package.nix b/pkgs/by-name/em/emmet-language-server/package.nix
index 5ba82a2d3e37..72b8482c7ba8 100644
--- a/pkgs/by-name/em/emmet-language-server/package.nix
+++ b/pkgs/by-name/em/emmet-language-server/package.nix
@@ -6,19 +6,19 @@
   fetchFromGitHub,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "emmet-language-server";
   version = "2.6.0";
 
   src = fetchFromGitHub {
     owner = "olrtg";
     repo = "emmet-language-server";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-R20twrmfLz9FP87qkjgz1R/n+Nhzwn22l9t/2fyuVeM=";
   };
 
   pnpmDeps = pnpm_9.fetchDeps {
-    inherit pname version src;
+    inherit (finalAttrs) pname version src;
     hash = "sha256-5Q1H3A3S+1VRKLXouodKxVvcnUTZz0B6PMFMBe/8+nc=";
   };
 
@@ -50,9 +50,9 @@ stdenvNoCC.mkDerivation rec {
   meta = {
     description = "Language server for emmet.io";
     homepage = "https://github.com/olrtg/emmet-language-server";
-    changelog = "https://github.com/olrtg/emmet-language-server/releases/tag/v${version}";
+    changelog = "https://github.com/olrtg/emmet-language-server/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "emmet-language-server";
   };
-}
+})
