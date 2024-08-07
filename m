From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] localsend: remove a with lib
Date: Wed, 07 Aug 2024 17:45:41 +0000
Message-ID: <333047.patch.3a6ef929de06@nixpkgs.nixlore.dev>
In-Reply-To: <333047@nixpkgs.nixlore.dev>
References: <333047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333047/commits/3a6ef929de0680abe7a467dc1b0ebe3806d61416
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/localsend/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/localsend/package.nix b/pkgs/by-name/lo/localsend/package.nix
index d27d1b44fff1..8fbfc3acbf0d 100644
--- a/pkgs/by-name/lo/localsend/package.nix
+++ b/pkgs/by-name/lo/localsend/package.nix
@@ -100,12 +100,12 @@ let
     };
   };
 
-  metaCommon = with lib; {
+  metaCommon = {
     description = "Open source cross-platform alternative to AirDrop";
     homepage = "https://localsend.org/";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     mainProgram = "localsend";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       sikmir
       linsui
       pandapip1
