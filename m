From: "panda2134" <me@panda2134.site>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] jetbrains.*: add tests for remote-dev on linux
Date: Tue, 19 Mar 2024 16:35:58 +0000
Message-ID: <297216.patch.e8003a0b2200@nixpkgs.nixlore.dev>
In-Reply-To: <297216@nixpkgs.nixlore.dev>
References: <297216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297216/commits/e8003a0b220053d396f8d513ca7dcc9a3371d3ed
X-GitHub-Login: panda2134
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/bin/linux.nix    | 8 ++++++++
 pkgs/applications/editors/jetbrains/source/build.nix | 7 +++++++
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/jetbrains/bin/linux.nix b/pkgs/applications/editors/jetbrains/bin/linux.nix
index ca70c4e4cec5..81fc13709938 100644
--- a/pkgs/applications/editors/jetbrains/bin/linux.nix
+++ b/pkgs/applications/editors/jetbrains/bin/linux.nix
@@ -13,6 +13,7 @@
 , libnotify
 , udev
 , e2fsprogs
+, runCommand
 , python3
 , autoPatchelfHook
 , vmopts ? null
@@ -123,6 +124,13 @@ with stdenv; lib.makeOverridable mkDerivation (rec {
 
     runHook postInstall
   '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    remote_dev_output=$(${coreutils}/bin/timeout 10s $out/bin/${pname}-remote-dev-server run $(mktemp -d) || true)
+    echo $remote_dev_output | grep "Join link"
+  '';
+
 } // lib.optionalAttrs (!(meta.license.free or true)) {
   preferLocalBuild = true;
 })
diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
index a9d509128f87..604200ef238e 100644
--- a/pkgs/applications/editors/jetbrains/source/build.nix
+++ b/pkgs/applications/editors/jetbrains/source/build.nix
@@ -9,6 +9,7 @@
 , rustPlatform
 
 , ant
+, coreutils
 , cmake
 , glib
 , jetbrains
@@ -268,6 +269,12 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
+  doInstallCheck = true;
+  installCheckPhase = ''
+    remote_dev_output=$(${coreutils}/bin/timeout 10s $out/bin/${pname}-remote-dev-server run $(mktemp -d))
+    echo $remote_dev_output | grep "Join link"
+  '';
+
   passthru = {
     inherit libdbm fsnotifier jps-bootstrap;
   };
