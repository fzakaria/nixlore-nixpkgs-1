From: "Onur Cakmak" <occ@occ.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix #131353 - Don't wrap `byobu-launch` script and set BYOBU_PREFIX explicitly
Date: Wed, 10 Jan 2024 02:17:06 +0000
Message-ID: <279950.patch.1ab4670f4d90@nixpkgs.nixlore.dev>
In-Reply-To: <279950@nixpkgs.nixlore.dev>
References: <279950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279950/commits/1ab4670f4d90f3e37782feb736c0edf3e5c283fb
X-GitHub-Login: occ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/by/byobu/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/by/byobu/package.nix b/pkgs/by-name/by/byobu/package.nix
index df1b769f2b7d..8c98a9f74c66 100644
--- a/pkgs/by-name/by/byobu/package.nix
+++ b/pkgs/by-name/by/byobu/package.nix
@@ -65,6 +65,12 @@ stdenv.mkDerivation (finalAttrs: {
     cp --remove-destination $out/bin/byobu $out/bin/byobu-tmux
 
     for file in $out/bin/byobu*; do
+      # Don't wrap byobu-launch and byobu-launcher -- See: https://github.com/NixOS/nixpkgs/issues/131353
+      if [ "$(basename $file)" == "byobu-launch" ] || [ "$(basename $file)" == "byobu-launcher" ]
+      then
+        continue
+      fi
+
       # We don't use the usual "-wrapped" suffix because arg0 within the shebang
       # scripts points to the filename and byobu matches against this to know
       # which backend to start with
@@ -73,12 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
       makeWrapper "$out/bin/.$bname" "$out/bin/$bname" \
         --argv0 $bname \
         --prefix PATH ":" "$out/bin" \
-        --set BYOBU_PATH ${
-          lib.makeBinPath [
-            vim
-            bc
-          ]
-        } \
+        --set BYOBU_PREFIX "$out" \
         --set BYOBU_PYTHON "${pythonEnv}/bin/python"
     done
   '';
