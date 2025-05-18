From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] watchexec: avoid with lib;
Date: Sun, 18 May 2025 12:26:32 +0000
Message-ID: <408366.patch.548afb3c372a@nixpkgs.nixlore.dev>
In-Reply-To: <408366@nixpkgs.nixlore.dev>
References: <408366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408366/commits/548afb3c372a67114a8b1bcd6ff18db07652b823
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/watchexec/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/watchexec/package.nix b/pkgs/by-name/wa/watchexec/package.nix
index b2785f3d8655..f53c82d7a630 100644
--- a/pkgs/by-name/wa/watchexec/package.nix
+++ b/pkgs/by-name/wa/watchexec/package.nix
@@ -38,11 +38,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellCompletion --zsh --name _watchexec completions/zsh
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Executes commands in response to file modifications";
     homepage = "https://watchexec.github.io/";
-    license = with licenses; [ asl20 ];
-    maintainers = [ maintainers.michalrus ];
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [
+      michalrus
+    ];
     mainProgram = "watchexec";
   };
 })
