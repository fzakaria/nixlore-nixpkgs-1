From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ps3-disc-dumper: remove `with lib;`, order `meta` attrs
Date: Fri, 13 Dec 2024 18:18:32 +0000
Message-ID: <364983.patch.bf8352fc1e05@nixpkgs.nixlore.dev>
In-Reply-To: <364983@nixpkgs.nixlore.dev>
References: <364983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364983/commits/bf8352fc1e05e08ece545026bee5e133aa82212c
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/ps3-disc-dumper/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ps/ps3-disc-dumper/package.nix b/pkgs/by-name/ps/ps3-disc-dumper/package.nix
index 4515d1cc9125..d6a5aa868e2b 100644
--- a/pkgs/by-name/ps/ps3-disc-dumper/package.nix
+++ b/pkgs/by-name/ps/ps3-disc-dumper/package.nix
@@ -37,12 +37,14 @@ buildDotnetModule rec {
 
   passthru.updateScript = ./update.sh;
 
-  meta = with lib; {
-    homepage = "https://github.com/13xforever/ps3-disc-dumper";
+  meta = {
     description = "Handy utility to make decrypted PS3 disc dumps";
-    license = licenses.mit;
-    maintainers = with maintainers; [ evanjs ];
-    platforms = [ "x86_64-linux" ];
+    homepage = "https://github.com/13xforever/ps3-disc-dumper";
+    license = lib.licenses.mit;
     mainProgram = "ps3-disc-dumper";
+    maintainers = with lib.maintainers; [
+      evanjs
+    ];
+    platforms = [ "x86_64-linux" ];
   };
 }
