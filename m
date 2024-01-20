From: "Gabriella Gonzalez" <GenuineGabriella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] Fix evaluation error on Linux
Date: Sat, 20 Jan 2024 19:31:20 +0000
Message-ID: <282401.patch.0474c0aff4d9@nixpkgs.nixlore.dev>
In-Reply-To: <282401@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401/commits/0474c0aff4d98597516290a451a236bd95860c67
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/nodes.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index b2ffeeaa9e00..7941d69e38d2 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -18,7 +18,7 @@ let
 
   guestSystem =
     if hostPlatform.isLinux
-    then hostPkgs.system
+    then hostPlatform.system
     else
       let
         hostToGuest = {
