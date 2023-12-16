From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] mpich: handle empty withPm correctly
Date: Sat, 16 Dec 2023 19:30:17 +0000
Message-ID: <274804.patch.9bf0a8291211@nixpkgs.nixlore.dev>
In-Reply-To: <274804@nixpkgs.nixlore.dev>
References: <274804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274804/commits/9bf0a82912112f4102387ef5247d89c2544c49a0
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mpich/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
index 8f3d1f92be7f..5b52e9d34ae7 100644
--- a/pkgs/development/libraries/mpich/default.nix
+++ b/pkgs/development/libraries/mpich/default.nix
@@ -17,7 +17,7 @@ let
     withPm
   else
     builtins.filter builtins.isString (builtins.split ":" withPm);
-  withPm' = builtins.concatStringsSep ":" processManagers;
+  withPm' = if processManagers != [ ] then builtins.concatStringsSep ":" processManagers else "no";
 in
 
 assert (ch4backend.pname == "ucx" || ch4backend.pname == "libfabric");
