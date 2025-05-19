From: "iofq" <cjriddz@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python312Packages.ffpyplayer: init at 4.5.3
Date: Mon, 19 May 2025 04:16:15 +0000
Message-ID: <408590.patch.f641798a1a79@nixpkgs.nixlore.dev>
In-Reply-To: <408590@nixpkgs.nixlore.dev>
References: <408590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408590/commits/f641798a1a79c539534f43861e511291707a3c17
X-GitHub-Login: iofq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ffpyplayer/default.nix     | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/ffpyplayer/default.nix

diff --git a/pkgs/development/python-modules/ffpyplayer/default.nix b/pkgs/development/python-modules/ffpyplayer/default.nix
new file mode 100644
index 000000000000..8041ee3b7db1
--- /dev/null
+++ b/pkgs/development/python-modules/ffpyplayer/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchurl,
+  stdenv,
+}:
+let
+  wheel =
+    if stdenv.hostPlatform.isDarwin then
+      "macosx_10_13_universal2.whl"
+    else if stdenv.hostPlatform.isAarch64 then
+      "manylinux_2_17_aarch64.manylinux2014_aarch64.whl"
+    else
+      "manylinux_2_17_x86_64.manylinux2014_x86_64.whl";
+in
+buildPythonPackage rec {
+  pname = "ffpyplayer";
+  version = "4.5.3";
+  format = "wheel";
+  disabled = pythonOlder "3.9";
+
+  src = fetchurl {
+    url = "https://github.com/matham/ffpyplayer/releases/download/v${version}/ffpyplayer-${version}-cp313-cp313-${wheel}";
+    hash =
+      if stdenv.hostPlatform.isDarwin then
+        "sha256-RBiI9Ct229fDAF9E1xRfcTodjOIzUbvEgLn6BeRmKvs="
+      else if stdenv.hostPlatform.isAarch64 then
+        "sha256-PgEswclDVwAJ+tAkpnW99Dsx6OHQwHCXFeYRvfWrOVk="
+      else
+        "sha256-WGsEzVmxvDp1nZdy3igRckgOFmd4aTR0JJrh4SVKQn8=";
+  };
+
+  pythonImportsCheck = [ "ffpyplayer" ];
+
+  meta = with lib; {
+    description = "A cython implementation of an ffmpeg based player.";
+    homepage = "https://matham.github.io/ffpyplayer/index.html";
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ iofq ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fb6a3121815c..c58d9cc3cd8c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5416,6 +5416,8 @@ self: super: with self; {
 
   ffmpy = callPackage ../development/python-modules/ffmpy { };
 
+  ffpyplayer = callPackage ../development/python-modules/ffpyplayer { };
+
   fhir-py = callPackage ../development/python-modules/fhir-py { };
 
   fiblary3-fork = callPackage ../development/python-modules/fiblary3-fork { };
