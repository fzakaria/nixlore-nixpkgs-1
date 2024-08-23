From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/36] update-dotnet-lockfiles: add startWith flag
Date: Fri, 23 Aug 2024 17:55:06 +0000
Message-ID: <336824.patch.988b57fa7442@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824/commits/988b57fa74422563041042e3a382d912b69fe146
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows you to resume after a failure by passing the name of the
first package you want to be fetched.
---
 maintainers/scripts/update-dotnet-lockfiles.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/maintainers/scripts/update-dotnet-lockfiles.nix b/maintainers/scripts/update-dotnet-lockfiles.nix
index ad1d6e20ee56..f9db675418d5 100644
--- a/maintainers/scripts/update-dotnet-lockfiles.nix
+++ b/maintainers/scripts/update-dotnet-lockfiles.nix
@@ -9,6 +9,7 @@
   infrastructure. Regular updates should be done through the individual packages
   update scripts.
  */
+{ startWith ? null }:
 let
   pkgs = import ../.. { config.allowAliases = false; };
 
@@ -40,7 +41,8 @@ let
     (lib.filter (p:
       (builtins.tryEval p.outPath).success ||
       builtins.trace "warning: skipping ${p.name} because it failed to evaluate" false)
-    (packagesWith (p: p ? fetch-deps) pkgs));
+    ((pkgs: (lib.drop (lib.lists.findFirstIndex (p: p.name == startWith) 0 pkgs) pkgs))
+    (packagesWith (p: p ? fetch-deps) pkgs)));
 
   helpText = ''
     Please run:
