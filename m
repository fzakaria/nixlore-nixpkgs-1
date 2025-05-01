From: "Culottes" <culottes@sagbot.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] noi: init at 0.4.0
Date: Thu, 01 May 2025 01:45:12 +0000
Message-ID: <403196.patch.329c2dc6b8b0@nixpkgs.nixlore.dev>
In-Reply-To: <403196@nixpkgs.nixlore.dev>
References: <403196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403196/commits/329c2dc6b8b0c624ca59d53760787c920ca742ed
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noi/package.nix | 34 +++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/no/noi/package.nix

diff --git a/pkgs/by-name/no/noi/package.nix b/pkgs/by-name/no/noi/package.nix
new file mode 100644
index 000000000000..45fa5cc8ec15
--- /dev/null
+++ b/pkgs/by-name/no/noi/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+
+appimageTools.wrapType2 rec {
+  pname = "noi";
+  version = "0.4.0";
+  src = fetchurl {
+    url = "https://github.com/lencx/Noi/releases/download/v${version}/Noi_linux_${version}.Appimage";
+    hash = "sha256-ZwI1MpEoQn48zaan/GB7St6b15jtPHjwoUfD6bPkA3A=";
+  };
+
+  extraInstallCommands =
+    let
+      contents = appimageTools.extract { inherit pname version src; };
+    in
+    ''
+      install -m 644 -D ${contents}/Noi.desktop -t $out/share/applications
+      echo "Icon=noi" >> $out/share/applications/Noi.desktop
+
+      install -m 644 -D ${contents}/usr/lib/noi/resources/icons/icon.png $out/share/icons/hicolor/512x512/apps/noi.png
+    '';
+
+  meta = {
+    description = "AI-enhanced, customizable browser designed to streamline your digital experience";
+    homepage = "https://noi.nofwl.com";
+    maintainers = with lib.maintainers; [ culxttes ];
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    mainProgram = "noi";
+  };
+}
