From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-workspace: refactor
Date: Sat, 22 Feb 2025 02:34:08 +0000
Message-ID: <384126.patch.2654e2a0eda6@nixpkgs.nixlore.dev>
In-Reply-To: <384126@nixpkgs.nixlore.dev>
References: <384126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384126/commits/2654e2a0eda6ccba38b00191097c7aa3110f6900
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-workspace/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gi/git-workspace/package.nix b/pkgs/by-name/gi/git-workspace/package.nix
index e09edde9d9eb..c22b4413ec76 100644
--- a/pkgs/by-name/gi/git-workspace/package.nix
+++ b/pkgs/by-name/gi/git-workspace/package.nix
@@ -13,9 +13,9 @@ rustPlatform.buildRustPackage rec {
 
   src = fetchFromGitHub {
     owner = "orf";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-sS452PCX2G49Q5tnScG+ySkUAhFctGsGZrMvQXL7WkY=";
+    repo = "git-workspace";
+    tag = "v${version}";
+    hash = "sha256-sS452PCX2G49Q5tnScG+ySkUAhFctGsGZrMvQXL7WkY=";
   };
 
   useFetchCargoVendor = true;
@@ -27,11 +27,11 @@ rustPlatform.buildRustPackage rec {
 
   passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     description = "Sync personal and work git repositories from multiple providers";
     homepage = "https://github.com/orf/git-workspace";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ misuzu ];
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ misuzu ];
     mainProgram = "git-workspace";
   };
 }
