From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: refactor meta section
Date: Fri, 27 Jun 2025 16:20:00 +0000
Message-ID: <420574.patch.c8d53b83e8cb@nixpkgs.nixlore.dev>
In-Reply-To: <420574@nixpkgs.nixlore.dev>
References: <420574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420574/commits/c8d53b83e8cbed624ae64e21bcca62c817cf054e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adenum/package.nix                    |  6 +++---
 pkgs/by-name/ad/adguardian/package.nix                |  6 +++---
 pkgs/by-name/ad/adidnsdump/package.nix                |  6 +++---
 pkgs/by-name/ad/adif-multitool/package.nix            |  6 +++---
 pkgs/by-name/ad/adl/package.nix                       |  8 ++++----
 pkgs/by-name/ad/adminerevo/package.nix                |  8 ++++----
 pkgs/by-name/ad/adolc/package.nix                     |  6 +++---
 pkgs/by-name/ad/adslib/package.nix                    |  6 +++---
 pkgs/by-name/ad/adwaita-icon-theme-legacy/package.nix |  8 ++++----
 pkgs/by-name/ae/aemu/package.nix                      |  6 +++---
 pkgs/by-name/ae/aeolus-stops/package.nix              |  8 ++++----
 pkgs/by-name/ae/aeron-cpp/package.nix                 | 10 +++++-----
 pkgs/by-name/ae/aeron/package.nix                     | 10 +++++-----
 pkgs/by-name/ae/aescrypt/package.nix                  |  8 ++++----
 14 files changed, 51 insertions(+), 51 deletions(-)

diff --git a/pkgs/by-name/ad/adenum/package.nix b/pkgs/by-name/ad/adenum/package.nix
index 3b79044ca636..326e373d812c 100644
--- a/pkgs/by-name/ad/adenum/package.nix
+++ b/pkgs/by-name/ad/adenum/package.nix
@@ -42,11 +42,11 @@ python3.pkgs.buildPythonApplication {
   # Project has no tests
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Tool to find misconfiguration through LDAP";
     mainProgram = "adenum";
     homepage = "https://github.com/SecuProject/ADenum";
-    license = with licenses; [ gpl3Only ];
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
diff --git a/pkgs/by-name/ad/adguardian/package.nix b/pkgs/by-name/ad/adguardian/package.nix
index f4966916c8ef..749c038db445 100644
--- a/pkgs/by-name/ad/adguardian/package.nix
+++ b/pkgs/by-name/ad/adguardian/package.nix
@@ -18,11 +18,11 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-yPDysaslL/7N60eZ/hqZl5ZXIsof/pvlgHYfW1mIWtI=";
 
-  meta = with lib; {
+  meta = {
     description = "Terminal-based, real-time traffic monitoring and statistics for your AdGuard Home instance";
     mainProgram = "adguardian";
     homepage = "https://github.com/Lissy93/AdGuardian-Term";
-    license = licenses.mit;
-    maintainers = with maintainers; [ GaetanLepage ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
   };
 }
diff --git a/pkgs/by-name/ad/adidnsdump/package.nix b/pkgs/by-name/ad/adidnsdump/package.nix
index b935efd8552d..52ce80b049d6 100644
--- a/pkgs/by-name/ad/adidnsdump/package.nix
+++ b/pkgs/by-name/ad/adidnsdump/package.nix
@@ -25,12 +25,12 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonImportsCheck = [ "adidnsdump" ];
 
-  meta = with lib; {
+  meta = {
     description = "Active Directory Integrated DNS dumping by any authenticated user";
     homepage = "https://github.com/dirkjanm/adidnsdump";
     changelog = "https://github.com/dirkjanm/adidnsdump/releases/tag/${src.tag}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
     mainProgram = "adidnsdump";
   };
 }
diff --git a/pkgs/by-name/ad/adif-multitool/package.nix b/pkgs/by-name/ad/adif-multitool/package.nix
index e9dcc76b0675..cecd034bc443 100644
--- a/pkgs/by-name/ad/adif-multitool/package.nix
+++ b/pkgs/by-name/ad/adif-multitool/package.nix
@@ -16,11 +16,11 @@ buildGoModule rec {
     hash = "sha256-qeAH8UTyEZn8As3wTjluONpjeT/5l9zicN5+8uwnbLo=";
   };
 
-  meta = with lib; {
+  meta = {
     description = "Command-line program for working with ham logfiles.";
     homepage = "https://github.com/flwyd/adif-multitool";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ mafo ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mafo ];
     mainProgram = "adifmt";
   };
 }
diff --git a/pkgs/by-name/ad/adl/package.nix b/pkgs/by-name/ad/adl/package.nix
index 0412846962fc..d4d9a5197cbe 100644
--- a/pkgs/by-name/ad/adl/package.nix
+++ b/pkgs/by-name/ad/adl/package.nix
@@ -45,12 +45,12 @@ stdenvNoCC.mkDerivation rec {
       --prefix PATH : ${lib.makeBinPath buildInputs}
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/RaitaroH/adl";
     description = "Popcorn anime scraper/downloader + trackma wrapper";
-    license = licenses.gpl3Only;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ weathercold ];
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ weathercold ];
     mainProgram = "adl";
   };
 }
diff --git a/pkgs/by-name/ad/adminerevo/package.nix b/pkgs/by-name/ad/adminerevo/package.nix
index 76af150c85dc..4d160e647507 100644
--- a/pkgs/by-name/ad/adminerevo/package.nix
+++ b/pkgs/by-name/ad/adminerevo/package.nix
@@ -62,16 +62,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Database management in a single PHP file";
     homepage = "https://docs.adminerevo.org";
-    license = with licenses; [
+    license = with lib.licenses; [
       asl20
       gpl2Only
     ];
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       shyim
     ];
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/ad/adolc/package.nix b/pkgs/by-name/ad/adolc/package.nix
index d74245b104e7..5312d65d95e9 100644
--- a/pkgs/by-name/ad/adolc/package.nix
+++ b/pkgs/by-name/ad/adolc/package.nix
@@ -23,10 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = lib.optional stdenv.cc.isClang llvmPackages.openmp;
 
-  meta = with lib; {
+  meta = {
     description = "Automatic Differentiation of C/C++";
     homepage = "https://github.com/coin-or/ADOL-C";
-    maintainers = [ maintainers.bzizou ];
-    license = licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ bzizou ];
+    license = lib.licenses.gpl2Plus;
   };
 })
diff --git a/pkgs/by-name/ad/adslib/package.nix b/pkgs/by-name/ad/adslib/package.nix
index aa039a0c99da..8c7849ed6344 100644
--- a/pkgs/by-name/ad/adslib/package.nix
+++ b/pkgs/by-name/ad/adslib/package.nix
@@ -20,10 +20,10 @@ stdenv.mkDerivation {
     cp adslib.so $out/lib/adslib.so
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Beckhoff protocol to communicate with TwinCAT devices";
     homepage = "https://github.com/stlehmann/ADS";
-    license = licenses.mit;
-    maintainers = with maintainers; [ jamiemagee ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jamiemagee ];
   };
 }
diff --git a/pkgs/by-name/ad/adwaita-icon-theme-legacy/package.nix b/pkgs/by-name/ad/adwaita-icon-theme-legacy/package.nix
index e798acf99c7b..fd366883870a 100644
--- a/pkgs/by-name/ad/adwaita-icon-theme-legacy/package.nix
+++ b/pkgs/by-name/ad/adwaita-icon-theme-legacy/package.nix
@@ -29,12 +29,12 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Fullcolor icon theme providing fallback for legacy apps";
     homepage = "https://gitlab.gnome.org/GNOME/adwaita-icon-theme-legacy";
     changelog = "https://gitlab.gnome.org/GNOME/adwaita-icon-theme-legacy/-/blob/${finalAttrs.version}/NEWS?ref_type=tags";
-    license = licenses.cc-by-sa-30;
-    teams = [ teams.gnome ];
-    platforms = platforms.all;
+    license = lib.licenses.cc-by-sa-30;
+    teams = with lib.teams; [ gnome ];
+    platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/ae/aemu/package.nix b/pkgs/by-name/ae/aemu/package.nix
index 969ec27581df..4b106fdc32a9 100644
--- a/pkgs/by-name/ae/aemu/package.nix
+++ b/pkgs/by-name/ae/aemu/package.nix
@@ -29,13 +29,13 @@ stdenv.mkDerivation {
     # "-DENABLE_VKCEREAL_TESTS=OFF"
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://android.googlesource.com/platform/hardware/google/aemu";
     description = "Android emulation utilities library";
-    maintainers = with maintainers; [ qyliss ];
+    maintainers = with lib.maintainers; [ qyliss ];
     # The BSD license comes from host-common/VpxFrameParser.cpp, which
     # incorporates some code from libvpx, which uses the 3-clause BSD license.
-    license = with licenses; [
+    license = with lib.licenses; [
       asl20
       mit
       bsd3
diff --git a/pkgs/by-name/ae/aeolus-stops/package.nix b/pkgs/by-name/ae/aeolus-stops/package.nix
index c4ba2f341231..ede644cb99ef 100644
--- a/pkgs/by-name/ae/aeolus-stops/package.nix
+++ b/pkgs/by-name/ae/aeolus-stops/package.nix
@@ -27,12 +27,12 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "aeolus synthesizer instrument definitions";
     homepage = "http://kokkinizita.linuxaudio.org/linuxaudio/aeolus/index.html";
-    license = licenses.lgpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
+    license = lib.licenses.lgpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
       nico202
       orivej
     ];
diff --git a/pkgs/by-name/ae/aeron-cpp/package.nix b/pkgs/by-name/ae/aeron-cpp/package.nix
index 4504ed3d2781..6e777bc412c1 100644
--- a/pkgs/by-name/ae/aeron-cpp/package.nix
+++ b/pkgs/by-name/ae/aeron-cpp/package.nix
@@ -113,15 +113,15 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Aeron Messaging C++ Library";
     homepage = "https://aeron.io/";
-    license = licenses.asl20;
+    license = lib.licenses.asl20;
     mainProgram = "aeronmd";
-    maintainers = [ maintainers.vaci ];
+    maintainers = with lib.maintainers; [ vaci ];
     sourceProvenance = [
-      sourceTypes.fromSource
-      sourceTypes.binaryBytecode
+      lib.sourceTypes.fromSource
+      lib.sourceTypes.binaryBytecode
     ];
   };
 }
diff --git a/pkgs/by-name/ae/aeron/package.nix b/pkgs/by-name/ae/aeron/package.nix
index e24a4db1c012..03c1112cb917 100644
--- a/pkgs/by-name/ae/aeron/package.nix
+++ b/pkgs/by-name/ae/aeron/package.nix
@@ -119,14 +119,14 @@ stdenv.mkDerivation {
     jar = aeronAll.jar;
   };
 
-  meta = with lib; {
+  meta = {
     description = "Low-latency messaging library";
     homepage = "https://aeron.io/";
-    license = licenses.asl20;
-    mainProgram = "${pname}-media-driver";
-    maintainers = [ maintainers.vaci ];
+    license = lib.licenses.asl20;
+    mainProgram = "aeron-media-driver";
+    maintainers = with lib.maintainers; [ vaci ];
     sourceProvenance = [
-      sourceTypes.binaryBytecode
+      lib.sourceTypes.binaryBytecode
     ];
   };
 }
diff --git a/pkgs/by-name/ae/aescrypt/package.nix b/pkgs/by-name/ae/aescrypt/package.nix
index 14cbc18efac5..f1eec7f36df4 100644
--- a/pkgs/by-name/ae/aescrypt/package.nix
+++ b/pkgs/by-name/ae/aescrypt/package.nix
@@ -29,15 +29,15 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libiconv ];
 
-  meta = with lib; {
+  meta = {
     description = "Encrypt files with Advanced Encryption Standard (AES)";
     homepage = "https://www.aescrypt.com/";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [
       lovek323
       qknight
     ];
     platforms = lib.platforms.all;
-    hydraPlatforms = with platforms; unix;
+    hydraPlatforms = lib.platforms.unix;
   };
 }
