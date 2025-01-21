From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] testers.testBuildFailure: fix
Date: Tue, 21 Jan 2025 16:39:10 +0000
Message-ID: <375585.patch.4c5458df2c8f@nixpkgs.nixlore.dev>
In-Reply-To: <375585@nixpkgs.nixlore.dev>
References: <375585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375585/commits/4c5458df2c8f91dedafcd4b213d42c0ae227d392
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduced by cf127c9dc389231b03bae610fec546e2017969ea, which changed
default-builder.sh, but forgot to tell testBuildFailure about it.
---
 pkgs/build-support/testers/default.nix       | 2 +-
 pkgs/build-support/testers/expect-failure.sh | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index fbe37c3b8678..0393895d53af 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -31,7 +31,7 @@
         };
       })
       orig.realBuilder or stdenv.shell
-    ] ++ orig.args or ["-e" (orig.builder or ../../stdenv/generic/default-builder.sh)];
+    ] ++ orig.args or ["-e" ../../stdenv/generic/source-stdenv.sh (orig.builder or ../../stdenv/generic/default-builder.sh)];
   });
 
   # See https://nixos.org/manual/nixpkgs/unstable/#tester-testEqualDerivation
diff --git a/pkgs/build-support/testers/expect-failure.sh b/pkgs/build-support/testers/expect-failure.sh
index e8eb612b0d8b..08199191be7d 100644
--- a/pkgs/build-support/testers/expect-failure.sh
+++ b/pkgs/build-support/testers/expect-failure.sh
@@ -35,7 +35,7 @@ echo "testBuildFailure: Original builder produced exit code: $r"
 # -----------------------------------------
 # Write the build log to the default output
 
-# Source structured attrs as per nixpkgs/pkgs/stdenv/generic/default-builder.sh
+# Source structured attrs as per nixpkgs/pkgs/stdenv/generic/source-stdenv.sh
 #
 # We need this so that we can read $outputs when `__structuredAttrs` is enabled
 #
