From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] rmate-sh: fix cross patching
Date: Thu, 01 May 2025 00:29:18 +0000
Message-ID: <403184.patch.0056729cb596@nixpkgs.nixlore.dev>
In-Reply-To: <403184@nixpkgs.nixlore.dev>
References: <403184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403184/commits/0056729cb5964c5226885abed2ea57f22b4480b8
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmate-sh/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rm/rmate-sh/package.nix b/pkgs/by-name/rm/rmate-sh/package.nix
index f3646a33f921..6b20d61484bf 100644
--- a/pkgs/by-name/rm/rmate-sh/package.nix
+++ b/pkgs/by-name/rm/rmate-sh/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   patsh,
   hostname,
+  coreutils,
 }:
 
 stdenv.mkDerivation rec {
@@ -19,6 +20,9 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ patsh ];
 
+  # needed for cross
+  buildInputs = [ coreutils ];
+
   buildPhase = ''
     runHook preBuild
 
@@ -26,7 +30,7 @@ stdenv.mkDerivation rec {
       --replace-fail \
         'echo "hostname"' \
         'echo "${hostname}/bin/hostname"'
-    patsh -f rmate -s ${builtins.storeDir}
+    patsh -f rmate -s ${builtins.storeDir} --path "$HOST_PATH"
 
     runHook postBuild
   '';
