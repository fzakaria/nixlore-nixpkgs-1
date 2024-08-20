From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra_unstable: 2024-07-09 -> 2024-08-20
Date: Tue, 20 Aug 2024 23:08:40 +0000
Message-ID: <336192.patch.b087b17d92c1@nixpkgs.nixlore.dev>
In-Reply-To: <336192@nixpkgs.nixlore.dev>
References: <336192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336192/commits/b087b17d92c1aa8140cdda3034c77c44c3af6570
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NixOS/hydra/compare/d7986226f0666d5aa0032fdcdb9f38eef6a91dd3...4bb2f08be14ff86d57b94b520a6cd2181efaee36
---
 pkgs/development/tools/misc/hydra/unstable.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/tools/misc/hydra/unstable.nix b/pkgs/development/tools/misc/hydra/unstable.nix
index 8c6f089099f2..2416ce700c89 100644
--- a/pkgs/development/tools/misc/hydra/unstable.nix
+++ b/pkgs/development/tools/misc/hydra/unstable.nix
@@ -123,13 +123,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hydra";
-  version = "2024-07-09";
+  version = "2024-08-20";
 
   src = fetchFromGitHub {
     owner = "NixOS";
     repo = "hydra";
-    rev = "d7986226f0666d5aa0032fdcdb9f38eef6a91dd3";
-    hash = "sha256-9DW0tAiAOfglua76t3viSvIw1gR1EETf0HTAmZklc3I=";
+    rev = "4bb2f08be14ff86d57b94b520a6cd2181efaee36";
+    hash = "sha256-NzsqjLSobba4BJ5FS3vccC9rAH0OE9XI97geGj0KHts=";
   };
 
   buildInputs = [
@@ -205,19 +205,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  postPatch = ''
-    # Change 5s timeout for init to 30s
-    substituteInPlace t/lib/HydraTestContext.pm \
-      --replace-fail 'expectOkay(5, ("hydra-init"));' 'expectOkay(30, ("hydra-init"));'
-  '';
-
   preCheck = ''
     patchShebangs .
     export LOGNAME=''${LOGNAME:-foo}
     # set $HOME for bzr so it can create its trace file
     export HOME=$(mktemp -d)
-    # remove flaky test
-    rm t/Hydra/Controller/User/ldap-legacy.t
   '';
 
   postInstall = ''
