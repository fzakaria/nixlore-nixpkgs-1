From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writeTextFile: allow passing in anything
Date: Sun, 26 Nov 2023 21:45:13 +0000
Message-ID: <270273.patch.983a9ccc7cf7@nixpkgs.nixlore.dev>
In-Reply-To: <270273@nixpkgs.nixlore.dev>
References: <270273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270273/commits/983a9ccc7cf7107a068c6258548ffad97b61b8cb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eg __contentAddressed = true
---
 pkgs/build-support/trivial-builders/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 744c7807f463..2ccce2cb84c6 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -140,17 +140,18 @@ rec {
     , meta ? { }
     , allowSubstitutes ? false
     , preferLocalBuild ? true
-    }:
+    , ...
+    }@args:
     let
       matches = builtins.match "/bin/([^/]+)" destination;
     in
     runCommand name
-      { inherit text executable checkPhase allowSubstitutes preferLocalBuild;
+      ({ inherit text executable checkPhase allowSubstitutes preferLocalBuild;
         passAsFile = [ "text" ];
         meta = lib.optionalAttrs (executable && matches != null) {
           mainProgram = lib.head matches;
         } // meta;
-      }
+      } // removeAttrs args [ "destination" ])
       ''
         target=$out${lib.escapeShellArg destination}
         mkdir -p "$(dirname "$target")"
