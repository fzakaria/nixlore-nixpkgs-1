From: "Mica Semrick" <mica@silentumbrella.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] aces-container: init at 1.0.2
Date: Sat, 31 Aug 2024 23:46:09 +0000
Message-ID: <338697.patch.13995fbc6868@nixpkgs.nixlore.dev>
In-Reply-To: <338697@nixpkgs.nixlore.dev>
References: <338697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338697/commits/13995fbc6868909bb0fc3a1312b32ba69a7acac7
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                           |  5 ++++
 pkgs/by-name/ac/aces-container/package.nix | 31 ++++++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ac/aces-container/package.nix

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 333d32deded3..e009b0655a37 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -92,6 +92,11 @@ lib.mapAttrs mkLicense ({
     free = false;
   };
 
+  ampas = {
+    spdxId = "AMPAS";
+    fullName = "Academy of Motion Picture Arts and Sciences BSD";
+  };
+
   aom = {
     fullName = "Alliance for Open Media Patent License 1.0";
     url = "https://aomedia.org/license/patent-license/";
diff --git a/pkgs/by-name/ac/aces-container/package.nix b/pkgs/by-name/ac/aces-container/package.nix
new file mode 100644
index 000000000000..0295d2ceba24
--- /dev/null
+++ b/pkgs/by-name/ac/aces-container/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "aces-container";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "ampas";
+    repo = "aces_container";
+    rev = "v${version}";
+    hash = "sha256-luMqXqlJ6UzoawEDmbK38lm3GHosaZm/mFJntBF54Y4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    description = "Reference Implementation of SMPTE ST2065-4";
+    homepage = "https://github.com/ampas/aces_container";
+    license = lib.licenses.ampas;
+    maintainers = with lib.maintainers; [ paperdigits ];
+    mainProgram = "aces-container";
+    platforms = lib.platforms.all;
+  };
+}
