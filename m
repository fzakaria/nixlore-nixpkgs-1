From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] makeHardcodeGsettingsPatch: Use genericBuild to run phases manually
Date: Mon, 25 Mar 2024 23:26:31 +0000
Message-ID: <299045.patch.778c348dd108@nixpkgs.nixlore.dev>
In-Reply-To: <299045@nixpkgs.nixlore.dev>
References: <299045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299045/commits/778c348dd1081e57fed0615c70ba5461bea00baa
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/make-hardcode-gsettings-patch/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/make-hardcode-gsettings-patch/default.nix b/pkgs/build-support/make-hardcode-gsettings-patch/default.nix
index 820b003e3c6f..c800197ea848 100644
--- a/pkgs/build-support/make-hardcode-gsettings-patch/default.nix
+++ b/pkgs/build-support/make-hardcode-gsettings-patch/default.nix
@@ -68,9 +68,8 @@ runCommand
     ];
   }
   ''
-    unpackPhase
-    cd "''${sourceRoot:-.}"
-    patchPhase
+    # Unpack and patch
+    phases="''${prePhases[*]-} unpackPhase patchPhase" genericBuild
     set -x
     cp ${builtins.toFile "glib-schema-to-var.json" (builtins.toJSON schemaIdToVariableMapping)} ./glib-schema-to-var.json
     git init
