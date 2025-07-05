From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/redis: fix maintainers in test
Date: Sat, 05 Jul 2025 18:45:49 +0000
Message-ID: <422768.patch.0c2e1551074e@nixpkgs.nixlore.dev>
In-Reply-To: <422768@nixpkgs.nixlore.dev>
References: <422768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422768/commits/0c2e1551074e84d1dcbebbd8b3a125445f2179c0
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed while reviewing #422084 (I have `checkMeta = true;` enabled):

    - key 'meta.maintainers' has invalid value; expected listOf<attrsOf<any>>, got
               [
                 { /* flokli */ }
                 [
                   /* members of helsinki-systems */
                 ]
               ]
           , refusing to evaluate.
---
 nixos/tests/redis.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/tests/redis.nix b/nixos/tests/redis.nix
index 6c84701c9c0a..8a80c0630f40 100644
--- a/nixos/tests/redis.nix
+++ b/nixos/tests/redis.nix
@@ -21,8 +21,7 @@ let
       inherit name;
       meta.maintainers = [
         lib.maintainers.flokli
-        lib.teams.helsinki-systems.members
-      ];
+      ] ++ lib.teams.helsinki-systems.members;
 
       nodes = {
         machine =
