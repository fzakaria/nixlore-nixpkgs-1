From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mlterm: use gcc13
Date: Sat, 04 Jan 2025 19:25:55 +0000
Message-ID: <370949.patch.f106f7099527@nixpkgs.nixlore.dev>
In-Reply-To: <370949@nixpkgs.nixlore.dev>
References: <370949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370949/commits/f106f7099527e16b9bb8221106340f012c2e6986
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to compile in a way that is probably only comprehensible to exactly one
person on earth which is upstream.
---
 pkgs/applications/terminal-emulators/mlterm/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
index 5413ee142692..95d63d772459 100644
--- a/pkgs/applications/terminal-emulators/mlterm/default.nix
+++ b/pkgs/applications/terminal-emulators/mlterm/default.nix
@@ -1,5 +1,6 @@
-{
+args@{
   stdenv,
+  gcc13Stdenv,
   lib,
   fetchFromGitHub,
   pkg-config,
@@ -98,6 +99,7 @@ let
       commaSepList = lib.concatStringsSep "," (builtins.attrNames (lib.filterAttrs (n: v: v) attrset));
     in
     lib.withFeatureAs (commaSepList != "") featureName commaSepList;
+  stdenv = if args.stdenv.cc.isGNU then args.gcc13Stdenv else args.stdenv;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mlterm";
