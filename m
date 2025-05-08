From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ci/eval: use correct maintainer and team positions
Date: Thu, 08 May 2025 08:00:54 +0000
Message-ID: <405159.patch.fe49b3cf3b69@nixpkgs.nixlore.dev>
In-Reply-To: <405159@nixpkgs.nixlore.dev>
References: <405159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405159/commits/fe49b3cf3b6947c64e1c32b34b96fef7d4eaa31c
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to pass through the maintainers and teams positions from the
original meta so pings work correctly, since check-meta clobbers the
original attribute positions in them.

Tested with `maintainers/scripts/get-maintainer-pings-between.sh` on a
handful of major packages maintained by both individuals and teams.

(cherry picked from commit 92bd743239823dc7c80572539528398f722a9278)
---
 ci/eval/compare/maintainers.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
index 8fb43be4d8e7..b8a45e217155 100644
--- a/ci/eval/compare/maintainers.nix
+++ b/ci/eval/compare/maintainers.nix
@@ -53,9 +53,7 @@ let
     // {
       # TODO: Refactor this so we can ping entire teams instead of the individual members.
       # Note that this will require keeping track of GH team IDs in "maintainers/teams.nix".
-      maintainers =
-        meta.maintainers or [ ]
-        ++ lib.flatten (map (team: team.members or [ ]) (meta.teams or [ ]));
+      maintainers = meta.maintainers or [ ];
     }
   ) attrsWithPackages;
 
