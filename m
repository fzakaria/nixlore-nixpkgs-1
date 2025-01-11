From: "Palmer Cox" <p@lmercox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix optional-dependencies in mkPythonEditablePackage
Date: Sat, 11 Jan 2025 04:21:09 +0000
Message-ID: <372827.patch.a7f1305bc150@nixpkgs.nixlore.dev>
In-Reply-To: <372827@nixpkgs.nixlore.dev>
References: <372827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372827/commits/a7f1305bc1500fd406a0c8a339aa9b971f423341
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that optional-dependencies looks something like:

    optional-dependencies = {
        extra1 = [ package1 package2 ];
    };

And the goal is to transform that into some JSON that works as a
pyproject file. So, its supposed to look something like:

    {
        "optional-dependencies": {
            "extra1": [ "package1" "package2" ]
        }
    }

Previously, we were trying to do that converstion with:

    optional-dependencies = lib.mapAttrs (_: lib.getName) optional-dependencies;

The problem is that we're calling lib.getName on the array of
dependencies. Instead, we convert the code to call lib.getName on each
individual dependency in the array.
---
 pkgs/development/interpreters/python/editable.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/editable.nix b/pkgs/development/interpreters/python/editable.nix
index df63bbd14fe3..2a492e54c301 100644
--- a/pkgs/development/interpreters/python/editable.nix
+++ b/pkgs/development/interpreters/python/editable.nix
@@ -50,7 +50,7 @@ let
         entry-points
         ;
       dependencies = map lib.getName dependencies';
-      optional-dependencies = lib.mapAttrs (_: lib.getName) optional-dependencies;
+      optional-dependencies = lib.mapAttrs (_: map lib.getName) optional-dependencies;
     };
 
     # Allow empty package
