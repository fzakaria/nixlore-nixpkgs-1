From: "John Hollowell" <jhollowe@johnhollowell.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hamrs: init at 1.0.7
Date: Sun, 28 Jul 2024 23:37:58 +0000
Message-ID: <330745.patch.28819016efe6@nixpkgs.nixlore.dev>
In-Reply-To: <330745@nixpkgs.nixlore.dev>
References: <330745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330745/commits/28819016efe604ef8d93fddcdf49a4630ac84b9d
X-GitHub-Login: jhollowe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hamrs/package.nix | 56 +++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ha/hamrs/package.nix

diff --git a/pkgs/by-name/ha/hamrs/package.nix b/pkgs/by-name/ha/hamrs/package.nix
new file mode 100644
index 000000000000..45937658d4bb
--- /dev/null
+++ b/pkgs/by-name/ha/hamrs/package.nix
@@ -0,0 +1,56 @@
+{
+  appimageTools,
+  lib,
+  fetchurl,
+  stdenv,
+}:
+
+let
+  suffix =
+    {
+      aarch64-linux = "linux-armv7l";
+      x86_64-linux = "linux-x86_64";
+      i686-linux = "linux-i386";
+    }
+    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+in
+appimageTools.wrapType2 rec {
+  pname = "hamrs";
+  version = "1.0.7";
+
+  src = fetchurl {
+    url = "https://hamrs-releases.s3.us-east-2.amazonaws.com/${version}/hamrs-${version}-${suffix}.AppImage";
+    hash =
+      {
+        aarch64-linux = "sha256-nBW8q7LVWQz93LkTc+c36H+2ymLLwLKfxePUwEm3D2E=";
+        x86_64-linux = "sha256-tplp7TADvbxkk5qBb4c4zm4mrzrVtW/WVUjiolBBJHc=";
+        i686-linux = "sha256-PllxLMBsPCedKU7OUN0nqi4qtQ57l2Z+huLfkfaBfT4=";
+      }
+      .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+  };
+
+  extraInstallCommands =
+    let
+      contents = appimageTools.extract { inherit pname version src; };
+    in
+    ''
+      install -m 444 -D ${contents}/${pname}.desktop -t $out/share/applications
+      substituteInPlace $out/share/applications/${pname}.desktop \
+        --replace-fail 'Exec=AppRun' 'Exec=${pname}'
+      cp -r ${contents}/usr/share/icons $out/share
+    '';
+
+  meta = with lib; {
+    description = "A simple, portable logger tailored for activities like Parks on the Air, Field Day, and more.";
+    homepage = "https://hamrs.app/";
+    license = licenses.unfree;
+    maintainers = [ maintainers.jhollowe ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+      "i686-linux"
+    ];
+    mainProgram = "hamrs";
+    sourceProvenance = [ sourceTypes.binaryNativeCode ];
+  };
+}
