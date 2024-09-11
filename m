From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] paup: rename to paup-cli
Date: Wed, 11 Sep 2024 22:44:18 +0000
Message-ID: <341265.patch.1fcd82e7c8eb@nixpkgs.nixlore.dev>
In-Reply-To: <341265@nixpkgs.nixlore.dev>
References: <341265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341265/commits/1fcd82e7c8eb399c153ed87aab3066643276b919
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paup-cli/package.nix | 52 ++++++++++++++++++++++++++++
 pkgs/by-name/pa/paup/package.nix     | 52 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 3 files changed, 53 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/pa/paup-cli/package.nix
 delete mode 100644 pkgs/by-name/pa/paup/package.nix

diff --git a/pkgs/by-name/pa/paup-cli/package.nix b/pkgs/by-name/pa/paup-cli/package.nix
new file mode 100644
index 000000000000..12796245bced
--- /dev/null
+++ b/pkgs/by-name/pa/paup-cli/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  autoPatchelfHook,
+  curl,
+  gfortran,
+  zlib,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "paup-cli";
+  version = "4.0a168";
+
+  src = fetchurl {
+    url = "http://phylosolutions.com/paup-test/paup4a168_centos64.gz";
+    hash = "sha256-41dZswlrIQ05f1zJzId78DKmPf0QH1SfrexzvCAUxq8=";
+  };
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    gunzip -c $src > paup
+
+    runHook postUnpack
+  '';
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+  buildInputs = [
+    curl
+    gfortran
+    zlib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 paup -t $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A software package for inferring evolutionary trees";
+    homepage = "http://phylosolutions.com/paup-test/";
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ pandapip1 ];
+    mainProgram = "paup";
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/by-name/pa/paup/package.nix b/pkgs/by-name/pa/paup/package.nix
deleted file mode 100644
index 62bb5206587a..000000000000
--- a/pkgs/by-name/pa/paup/package.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  autoPatchelfHook,
-  curl,
-  gfortran,
-  zlib,
-}:
-
-stdenvNoCC.mkDerivation {
-  pname = "paup";
-  version = "4.0a168";
-
-  src = fetchurl {
-    url = "http://phylosolutions.com/paup-test/paup4a168_centos64.gz";
-    hash = "sha256-41dZswlrIQ05f1zJzId78DKmPf0QH1SfrexzvCAUxq8=";
-  };
-
-  unpackPhase = ''
-    runHook preUnpack
-
-    gunzip -c $src > paup
-
-    runHook postUnpack
-  '';
-
-  nativeBuildInputs = [ autoPatchelfHook ];
-  buildInputs = [
-    curl
-    gfortran
-    zlib
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 paup -t $out/bin
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "A software package for inferring evolutionary trees";
-    homepage = "http://phylosolutions.com/paup-test/";
-    license = lib.licenses.unfree;
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    maintainers = with lib.maintainers; [ pandapip1 ];
-    mainProgram = "paup";
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6603b96b8191..d4dabc1083cb 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -924,6 +924,7 @@ mapAliases {
   paperless-ng = paperless-ngx; # Added 2022-04-11
   partition-manager = libsForQt5.partitionmanager; # Added 2024-01-08
   patchelfStable = patchelf; # Added 2024-01-25
+  paup =  paup-cli; # Added 2024-09-11
   pcsctools = pcsc-tools; # Added 2023-12-07
   pcsxr = throw "pcsxr was removed as it has been abandoned for over a decade; please use DuckStation, Mednafen, or the RetroArch PCSX ReARMed core"; # Added 2024-08-20
   pdf4tcl = tclPackages.pdf4tcl; # Added 2024-10-02
