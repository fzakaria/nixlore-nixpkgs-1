From: "Anderson Torres" <anderson.torres.8519@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uget-integrator: use installShellFiles
Date: Sun, 11 May 2025 20:03:32 +0000
Message-ID: <406261.patch.d2a707506969@nixpkgs.nixlore.dev>
In-Reply-To: <406261@nixpkgs.nixlore.dev>
References: <406261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406261/commits/d2a7075069697e55a3d97df4f3c4fdaaa296532b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ug/uget-integrator/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ug/uget-integrator/package.nix b/pkgs/by-name/ug/uget-integrator/package.nix
index cda04712302f..507e4c45c886 100644
--- a/pkgs/by-name/ug/uget-integrator/package.nix
+++ b/pkgs/by-name/ug/uget-integrator/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   uget,
   python3Packages,
+  installShellFiles,
 }:
 
 stdenv.mkDerivation rec {
@@ -17,7 +18,10 @@ stdenv.mkDerivation rec {
     sha256 = "0bfqwbpprxp5sy49p2hqcjdfj7zamnp2hhcnnyccffkn7pghx8pp";
   };
 
-  nativeBuildInputs = [ python3Packages.wrapPython ];
+  nativeBuildInputs = [
+    installShellFiles
+    python3Packages.wrapPython
+  ];
 
   buildInputs = [
     uget
@@ -29,7 +33,7 @@ stdenv.mkDerivation rec {
       substituteInPlace $f --replace "/usr" "$out"
     done
 
-    install -D -t $out/bin                                   bin/uget-integrator
+    installBin bin/uget-integrator
     install -D -t $out/etc/opt/chrome/native-messaging-hosts conf/com.ugetdm.chrome.json
     install -D -t $out/etc/chromium/native-messaging-hosts   conf/com.ugetdm.chrome.json
     install -D -t $out/etc/opera/native-messaging-hosts      conf/com.ugetdm.chrome.json
