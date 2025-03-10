From: "PAEPCKE, Michael" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliqr: add nix-update script hook, switch to finalAttrs
Date: Mon, 10 Mar 2025 19:04:00 +0000
Message-ID: <388781.patch.f361bde7592c@nixpkgs.nixlore.dev>
In-Reply-To: <388781@nixpkgs.nixlore.dev>
References: <388781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388781/commits/f361bde7592ca75d9eca9ec71201d6a0785c4391
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cliqr/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cl/cliqr/package.nix b/pkgs/by-name/cl/cliqr/package.nix
index b26329388a41..94c8fc4b17e3 100644
--- a/pkgs/by-name/cl/cliqr/package.nix
+++ b/pkgs/by-name/cl/cliqr/package.nix
@@ -2,16 +2,17 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "cliqr";
   version = "0.1.26";
 
   src = fetchFromGitHub {
     owner = "paepckehh";
     repo = "cliqr";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-JM5sWVby8dSFz2YtNXgU9z5fc6EI5nnxmpQN/71kdjI=";
   };
 
@@ -22,12 +23,14 @@ buildGoModule rec {
     "-w"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
-    changelog = "https://github.com/paepckehh/cliqr/releases/tag/v${version}";
+    changelog = "https://github.com/paepckehh/cliqr/releases/tag/v${finalAttrs.version}";
     homepage = "https://paepcke.de/cliqr";
     description = "Transfer, share data & secrets via console qr codes";
     license = lib.licenses.bsd3;
     mainProgram = "cliqr";
     maintainers = with lib.maintainers; [ paepcke ];
   };
-}
+})
