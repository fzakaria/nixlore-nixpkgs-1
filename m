From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] readline63: use canExecute to determine whether to run test
Date: Tue, 10 Sep 2024 20:28:37 +0000
Message-ID: <341095.patch.0c8d623c530b@nixpkgs.nixlore.dev>
In-Reply-To: <341095@nixpkgs.nixlore.dev>
References: <341095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341095/commits/0c8d623c530b0fa2c935a6336bb59eabbde7e591
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: seth <getchoo@tuta.io>
---
 pkgs/development/libraries/readline/6.3.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/readline/6.3.nix b/pkgs/development/libraries/readline/6.3.nix
index 80dd1eaffc13..d60338c0191b 100644
--- a/pkgs/development/libraries/readline/6.3.nix
+++ b/pkgs/development/libraries/readline/6.3.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation {
   patchFlags = [ "-p0" ];
 
   configureFlags =
-    lib.optional (stdenv.hostPlatform != stdenv.buildPlatform)
+    lib.optional (stdenv.buildPlatform.canExecute stdenv.hostPlatform)
       # This test requires running host code
       "bash_cv_wcwidth_broken=no";
 
