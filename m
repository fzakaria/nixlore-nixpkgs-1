From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildenv: fix version not being set
Date: Tue, 26 Nov 2024 22:48:51 +0000
Message-ID: <359448.patch.e37eeadacd2c@nixpkgs.nixlore.dev>
In-Reply-To: <359448@nixpkgs.nixlore.dev>
References: <359448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359448/commits/e37eeadacd2c20cde48c44af092c7838d923495f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/buildenv/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index c6b6acd5f8e2..ecd633fdbe43 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -77,17 +77,21 @@ let
     (lib.remove null)
   ];
 in runCommand name
-  rec {
+  (rec {
     inherit manifest ignoreCollisions checkCollisionContents passthru
             meta pathsToLink extraPrefix postBuild
-            nativeBuildInputs buildInputs pname version;
+            nativeBuildInputs buildInputs;
     pkgs = builtins.toJSON chosenOutputs;
     extraPathsFrom = lib.optional includeClosures (writeClosure pathsForClosure);
     preferLocalBuild = true;
     allowSubstitutes = false;
     # XXX: The size is somewhat arbitrary
     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
-  }
+  } // lib.optionalAttrs (pname != null) {
+    inherit pname;
+  } // lib.optionalAttrs (version != null) {
+    inherit version;
+  })
   ''
     ${buildPackages.perl}/bin/perl -w ${builder}
     eval "$postBuild"
