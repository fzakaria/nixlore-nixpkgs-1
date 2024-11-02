From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] goku: remove `with lib;` from `meta`
Date: Sat, 02 Nov 2024 14:59:35 +0000
Message-ID: <353144.patch.855ce12c2a9f@nixpkgs.nixlore.dev>
In-Reply-To: <353144@nixpkgs.nixlore.dev>
References: <353144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353144/commits/855ce12c2a9f08307010f3f66deadf37101e0de6
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/goku/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/darwin/goku/default.nix b/pkgs/os-specific/darwin/goku/default.nix
index 5271a7d45a20..339809a9c4a4 100644
--- a/pkgs/os-specific/darwin/goku/default.nix
+++ b/pkgs/os-specific/darwin/goku/default.nix
@@ -36,11 +36,11 @@ stdenv.mkDerivation (finalAttrs: {
     cp gokuw $out/bin
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Karabiner configurator";
     homepage = "https://github.com/yqrashawn/GokuRakuJoudo";
-    license = licenses.gpl3;
-    maintainers = [ maintainers.nikitavoloboev ];
-    platforms = platforms.darwin;
+    license = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.nikitavoloboev ];
+    platforms = lib.platforms.darwin;
   };
 })
