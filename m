From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gojo: use finalAttrs style
Date: Sun, 18 May 2025 09:08:35 +0000
Message-ID: <408300.patch.58886090b72d@nixpkgs.nixlore.dev>
In-Reply-To: <408300@nixpkgs.nixlore.dev>
References: <408300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408300/commits/58886090b72d78135090b4b1da1f7591bfc5665e
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gojo/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/go/gojo/package.nix b/pkgs/by-name/go/gojo/package.nix
index 7c6707420dbd..b675dabd5378 100644
--- a/pkgs/by-name/go/gojo/package.nix
+++ b/pkgs/by-name/go/gojo/package.nix
@@ -6,14 +6,14 @@
   nix-update-script,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "gojo";
   version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "itchyny";
     repo = "gojo";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-DMFTB5CgJTWf+P9ntgBgzdmcF2qjS9t3iUQ1Rer+Ab4=";
   };
 
@@ -24,7 +24,7 @@ buildGoModule rec {
   ];
   versionCheckProgramArg = "-v";
   postInstallCheck = ''
-    $out/bin/gojo -V > /dev/null
+    $out/bin/gojo --help > /dev/null
     seq 1 10 | $out/bin/gojo -a | grep '^\[1,2,3,4,5,6,7,8,9,10\]$' > /dev/null
   '';
   doInstallCheck = true;
@@ -34,9 +34,9 @@ buildGoModule rec {
   meta = {
     description = "Yet another Go implementation of jo";
     homepage = "https://github.com/itchyny/gojo";
-    changelog = "https://github.com/itchyny/gojo/releases/tag/v${version}";
+    changelog = "https://github.com/itchyny/gojo/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ xiaoxiangmoe ];
     mainProgram = "gojo";
   };
-}
+})
