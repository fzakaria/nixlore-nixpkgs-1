From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] openvscode-server: deterministic node_modules
Date: Thu, 20 Feb 2025 13:08:47 +0000
Message-ID: <383648.patch.48a57b346f06@nixpkgs.nixlore.dev>
In-Reply-To: <383648@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648/commits/48a57b346f0611094ba98b1e3b0b879541587678
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/openvscode-server/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
index cb5fe39a584b..d966a588473d 100644
--- a/pkgs/servers/openvscode-server/default.nix
+++ b/pkgs/servers/openvscode-server/default.nix
@@ -54,14 +54,14 @@ stdenv.mkDerivation (finalAttrs: {
         inherit (finalAttrs) src nativeBuildInputs;
         outputHashMode = "recursive";
         outputHashAlgo = "sha256";
-        outputHash = "sha256-5YRYCMrGi8DsJcH1SJtJhbdVEEaZ9WI467xGl1ClglY=";
+        outputHash = "sha256-P42Mue0mEWtUYk72SiKjHGgy+nxFhbz0ajazYW4ELcc=";
       }
       ''
         runPhase unpackPhase
         export HOME=$TMPDIR/home
         npm config set progress false
         npm config set cafile ${cacert}/etc/ssl/certs/ca-bundle.crt
-        for p in $(find -name package.json -exec dirname {} \;)
+        for p in $(find -name package-lock.json -exec dirname {} \;)
         do (
           cd $p
           if [ -e node_modules ]
@@ -70,10 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
             exit 0
           fi
           mkdir node_modules
-          if [ -e package-lock.json ]
-          then npm ci --ignore-scripts
-          else npm i --ignore-scripts
-          fi
+          npm ci --ignore-scripts
           mkdir -p $out/$p
           cp -r node_modules $out/$p/
         )
@@ -139,7 +136,7 @@ stdenv.mkDerivation (finalAttrs: {
     ''
     ## unpack all of the prefetched node_modules folders
     + ''
-      for p in $(find -name package.json -exec dirname {} \;)
+      for p in $(find -name package-lock.json -exec dirname {} \;)
       do (
         cd $p
         if [ -e node_modules ]
