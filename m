From: "aspauldingcode" <aspauldingcode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] macos-instantview: init
Date: Sat, 08 Mar 2025 22:43:37 +0000
Message-ID: <388312.patch.bf73d8335432@nixpkgs.nixlore.dev>
In-Reply-To: <388312@nixpkgs.nixlore.dev>
References: <388312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388312/commits/bf73d83354320c71b3b37f7276084a9567e40e5b
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macos-instantview/package.nix | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/ma/macos-instantview/package.nix

diff --git a/pkgs/by-name/ma/macos-instantview/package.nix b/pkgs/by-name/ma/macos-instantview/package.nix
new file mode 100644
index 000000000000..48eac7dee71a
--- /dev/null
+++ b/pkgs/by-name/ma/macos-instantview/package.nix
@@ -0,0 +1,50 @@
+{
+  stdenvNoCC,
+  fetchurl,
+  lib,
+  _7zz,
+}:
+
+stdenvNoCC.mkDerivation (self: {
+  pname = "instantview";
+  version = "V3.22R0002";
+
+  src = fetchurl {
+    url = "https://www.siliconmotion.com/downloads/macOS_InstantView_${self.version}.dmg";
+    hash = "sha256-PdgX9zCrVYtNbuOCYKVo9cegCG/VY7QXetivVsUltbg=";
+  };
+
+  nativeBuildInputs = [ _7zz ];
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/Applications"
+
+    # Extract the DMG using 7zip
+    7zz x "$src" -oextracted -y
+
+    # Find the extracted app bundle
+    appPath=$(find extracted -name 'macOS InstantView.app' -type d | head -n 1)
+
+    if [ -z "$appPath" ]; then
+      echo "Error: macOS InstantView.app not found in extracted DMG"
+      exit 1
+    fi
+
+    mv "$appPath" "$out/Applications/"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    platforms = lib.platforms.darwin;
+    description = "SM76x driver: InstantView™ Enables USB Docking Station to Plugin-and-display! Enlarge Your Screen to Learn / Work from Home!";
+    homepage = "https://www.siliconmotion.com/events/instantview/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ aspauldingcode ];
+  };
+})
