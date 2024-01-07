From: "Doosty" <blaz.prah071@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Update default.nix
Date: Sun, 07 Jan 2024 11:40:54 +0000
Message-ID: <279348.patch.f85002b8aa92@nixpkgs.nixlore.dev>
In-Reply-To: <279348@nixpkgs.nixlore.dev>
References: <279348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279348/commits/f85002b8aa92ab60204f263bcfcd29ce29cbaad0
X-GitHub-Login: Doosty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrap the script so it has access to calling keyd, migrate its config files to etc
---
 pkgs/tools/inputmethods/keyd/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/keyd/default.nix b/pkgs/tools/inputmethods/keyd/default.nix
index a059be9a0f9d..e6f6505c6476 100644
--- a/pkgs/tools/inputmethods/keyd/default.nix
+++ b/pkgs/tools/inputmethods/keyd/default.nix
@@ -5,6 +5,7 @@
 , runtimeShell
 , python3
 , nixosTests
+, makeWrapper
 }:
 
 let
@@ -27,6 +28,14 @@ let
     postPatch = ''
       substituteInPlace scripts/${pname} \
         --replace /bin/sh ${runtimeShell}
+      substituteInPlace scripts/${pname} \
+        --replace "CONFIG_PATH = os.getenv('HOME')+'/.config/keyd/app.conf'" "CONFIG_PATH = '/etc/keyd/application-mapper/app.conf'"
+      substituteInPlace scripts/${pname} \
+        --replace "LOCKFILE = os.getenv('HOME')+'/.config/keyd/app.lock'" "LOCKFILE = '/etc/keyd/application-mapper/app.lock'"
+      substituteInPlace scripts/${pname} \
+        --replace "LOGFILE = os.getenv('HOME')+'/.config/keyd/app.log'" "LOGFILE = '/etc/keyd/application-mapper/app.log'"
+      substituteInPlace scripts/${pname} \
+        --replace "~/.config/keyd/app.conf" "/etc/keyd/application-mapper/app.conf"
     '';
 
     propagatedBuildInputs = with pypkgs; [ xlib ];
@@ -57,13 +66,15 @@ stdenv.mkDerivation {
 
   buildInputs = [ systemd ];
 
+  nativeBuildInputs = [ makeWrapper ];
+
   enableParallelBuilding = true;
 
   # post-2.4.2 may need this to unbreak the test
   # makeFlags = [ "SOCKET_PATH/run/keyd/keyd.socket" ];
 
   postInstall = ''
-    ln -sf ${lib.getExe appMap} $out/bin/${appMap.pname}
+    makeWrapper ${appMap}/bin/${appMap.pname} $out/bin/keyd-application-mapper
     rm -rf $out/etc
   '';
 
