From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildLuarocksPackage:
Date: Tue, 02 Apr 2024 21:10:09 +0000
Message-ID: <301055.patch.114aab4e538a@nixpkgs.nixlore.dev>
In-Reply-To: <301055@nixpkgs.nixlore.dev>
References: <301055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301055/commits/114aab4e538ab5855c9406fc12705c76994275eb
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- split build from install which makes nix-shell easier to work with
- explains deps-mode=all
---
 .../interpreters/lua-5/build-luarocks-package.nix          | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
index 97ac535c9303..6cfface621b5 100644
--- a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
+++ b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
@@ -174,6 +174,11 @@ let
         LUAROCKS_EXTRA_ARGS=" --verbose"
     fi
 
+    # deps-mode=all tells luarocks to use every configured rocks_trees
+    luarocks $LUAROCKS_EXTRA_ARGS make --deps-mode=all --tree=. ''${rockspecFilename}
+    ls -l
+    # TODO move
+
     runHook postBuild
   '';
 
@@ -186,6 +191,7 @@ let
 
     # work around failing luarocks test for Write access
     mkdir -p $out
+    mv * $out/
 
     # luarocks make assumes sources are available in cwd
     # After the build is complete, it also installs the rock.
@@ -196,7 +202,6 @@ let
     # maybe we could reestablish dependency checking via passing --rock-trees
 
     nix_debug "ROCKSPEC $rockspecFilename"
-    luarocks $LUAROCKS_EXTRA_ARGS make --deps-mode=all --tree=$out ''${rockspecFilename}
 
     runHook postInstall
   '';
