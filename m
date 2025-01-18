From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] httpie-desktop: remove `with lib;`
Date: Sat, 18 Jan 2025 19:24:33 +0000
Message-ID: <374870.patch.24da1e0df836@nixpkgs.nixlore.dev>
In-Reply-To: <374870@nixpkgs.nixlore.dev>
References: <374870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374870/commits/24da1e0df8362754b959c6b17da0333b3e362095
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httpie-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ht/httpie-desktop/package.nix b/pkgs/by-name/ht/httpie-desktop/package.nix
index b383ab916a15..745ada5f71a2 100644
--- a/pkgs/by-name/ht/httpie-desktop/package.nix
+++ b/pkgs/by-name/ht/httpie-desktop/package.nix
@@ -34,11 +34,11 @@ appimageTools.wrapType2 rec {
         --replace-fail 'Exec=AppRun' 'Exec=httpie-desktop'
     '';
 
-  meta = with lib; {
+  meta = {
     description = "Cross-platform API testing client for humans. Painlessly test REST, GraphQL, and HTTP APIs";
     homepage = "https://github.com/httpie/desktop";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ luftmensch-luftmensch ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
     mainProgram = "httpie-desktop";
     platforms = [
       "x86_64-linux"
