From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/23] esp-clang: init at 16.0.0-20230516
Date: Sat, 24 Aug 2024 11:26:42 +0000
Message-ID: <336992.patch.160b9a47b39a@nixpkgs.nixlore.dev>
In-Reply-To: <336992@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992/commits/160b9a47b39a5355892ccc4577cac13efa73852d
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/esp-idf/esp-clang.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/es/esp-idf/esp-clang.nix

diff --git a/pkgs/by-name/es/esp-idf/esp-clang.nix b/pkgs/by-name/es/esp-idf/esp-clang.nix
new file mode 100644
index 000000000000..89aa18fdb342
--- /dev/null
+++ b/pkgs/by-name/es/esp-idf/esp-clang.nix
@@ -0,0 +1,24 @@
+{
+  autoPatchelfHook,
+  fetchurl,
+  lib,
+  libxml2,
+  libz,
+  sourceInfo ?
+    (builtins.fromJSON (builtins.readFile ./source-info.json)).tools.${stdenv.system}.esp-clang,
+  stdenv,
+}:
+stdenv.mkDerivation {
+  inherit (sourceInfo) pname version;
+  src = fetchurl { inherit (sourceInfo) name url sha256; };
+
+  dontBuild = true;
+  installPhase = "cp -R . $out";
+
+  nativeBuildInputs = lib.optional stdenv.isLinux autoPatchelfHook;
+  buildInputs = [
+    libxml2
+    libz
+    stdenv.cc.cc.lib
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 004007fb0b72..7eda728bc7a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29731,6 +29731,8 @@ with pkgs;
 
   errbot = callPackage ../applications/networking/errbot { };
 
+  esp-clang = callPackage ../by-name/es/esp-idf/esp-clang.nix { };
+
   espeak-classic = callPackage ../applications/audio/espeak { };
 
   espeak-ng = callPackage ../applications/audio/espeak-ng {
