From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] alsa-lib: validate UCM configuration
Date: Sat, 22 Mar 2025 10:24:43 +0000
Message-ID: <392058.patch.8f030cf86066@nixpkgs.nixlore.dev>
In-Reply-To: <392058@nixpkgs.nixlore.dev>
References: <392058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392058/commits/8f030cf8606666f67d0f47fcbf0eb8ca53a321df
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-lib/package.nix      | 24 +++++++++++++++++++++++
 pkgs/by-name/al/alsa-ucm-conf/package.nix |  8 ++++++--
 2 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alsa-lib/package.nix b/pkgs/by-name/al/alsa-lib/package.nix
index 4f442dd759e9..020c257d1539 100644
--- a/pkgs/by-name/al/alsa-lib/package.nix
+++ b/pkgs/by-name/al/alsa-lib/package.nix
@@ -2,8 +2,10 @@
   lib,
   stdenv,
   fetchurl,
+  fetchFromGitHub,
   alsa-topology-conf,
   alsa-ucm-conf,
+  python3,
   testers,
   directoryListingUpdater,
 }:
@@ -17,6 +19,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-f5g8qJykIIcsoW6Kn4+X+2PbbBxuJYW5Fzegi7A/Vmw=";
   };
 
+  alsa-tests = fetchFromGitHub {
+    owner = "alsa-project";
+    repo = "alsa-tests";
+    rev = "53d34b67078540273899e15544e01c6d996f5240";
+    hash = "sha256-eclBmTsPtUJ0kuVf5pCn20zgDz87Ne/V6g9KHTQxu1E=";
+  };
+
   patches = [
     # Add a "libs" field to the syntax recognized in the /etc/asound.conf file.
     # The nixos modules for pulseaudio, jack, and pipewire are leveraging this
@@ -32,6 +41,21 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s ${alsa-topology-conf}/share/alsa/topology $out/share/alsa
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ python3 ];
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    # validate UCM configuration
+    pushd ${finalAttrs.alsa-tests}/python/ucm-validator2
+    LD_LIBRARY_PATH="$out/lib" \
+      python3 ucm.py configs --ucmdir="$out/share/alsa/ucm2"
+    popd
+
+    runHook postInstallCheck
+  '';
+
   outputs = [
     "out"
     "dev"
diff --git a/pkgs/by-name/al/alsa-ucm-conf/package.nix b/pkgs/by-name/al/alsa-ucm-conf/package.nix
index d1f02fdcd655..f55d896b33d2 100644
--- a/pkgs/by-name/al/alsa-ucm-conf/package.nix
+++ b/pkgs/by-name/al/alsa-ucm-conf/package.nix
@@ -5,6 +5,7 @@
   stdenvNoCC,
   coreutils,
   kmod,
+  alsa-lib,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -39,8 +40,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=branch" ];
+  passthru = {
+    tests = { inherit alsa-lib; };
+    updateScript = nix-update-script {
+      extraArgs = [ "--version=branch" ];
+    };
   };
 
   meta = {
