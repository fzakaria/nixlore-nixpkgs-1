From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] stdenv: Make debug attributes stick around after override
Date: Mon, 29 Jul 2024 08:32:54 +0000
Message-ID: <330822.patch.5b15d2dd8541@nixpkgs.nixlore.dev>
In-Reply-To: <330822@nixpkgs.nixlore.dev>
References: <330822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330822/commits/5b15d2dd8541cc30f0ff3b71392bdb2f526658ee
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests use __bootPackages, and we'd like to support that even
if we override stdenv, e.g. to add devShell to mkDerivation in a
later commit.
---
 pkgs/stdenv/booter.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/stdenv/booter.nix b/pkgs/stdenv/booter.nix
index 81458cdb0339..d09730f79f8b 100644
--- a/pkgs/stdenv/booter.nix
+++ b/pkgs/stdenv/booter.nix
@@ -97,11 +97,13 @@ let
     let
       args = stageFun prevStage;
       args' = args // {
-        stdenv = args.stdenv // {
-          # For debugging
-          __bootPackages = prevStage;
-          __hatPackages = nextStage;
-        };
+        stdenv = args.stdenv.override (prevArgs: {
+          # Extra package attributes for debugging
+          extraAttrs = prevArgs.extraAttrs or { } // {
+            __bootPackages = prevStage;
+            __hatPackages = nextStage;
+          };
+        });
       };
       thisStage =
         if args.__raw or false then
