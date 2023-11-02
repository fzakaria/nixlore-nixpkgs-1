From: "Martino Fontana" <tinozzo123@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-goal-launcher: init at 2.4.0
Date: Thu, 02 Nov 2023 21:21:24 +0000
Message-ID: <265090.patch.4a1fcaec4ea4@nixpkgs.nixlore.dev>
In-Reply-To: <265090@nixpkgs.nixlore.dev>
References: <265090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265090/commits/4a1fcaec4ea45676ff575aa68b4e8c3e596c3dce
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/op/open-goal-launcher/package.nix | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/op/open-goal-launcher/package.nix

diff --git a/pkgs/by-name/op/open-goal-launcher/package.nix b/pkgs/by-name/op/open-goal-launcher/package.nix
new file mode 100644
index 000000000000..6d3681e70ef2
--- /dev/null
+++ b/pkgs/by-name/op/open-goal-launcher/package.nix
@@ -0,0 +1,37 @@
+{ lib
+, appimageTools
+, fetchurl
+}:
+
+let
+  pname = "open-goal-launcher";
+  version = "2.4.0";
+
+  src = fetchurl {
+    url = "https://github.com/open-goal/launcher/releases/download/v${version}/open-goal-launcher_${version}_amd64.AppImage";
+    sha256 = "sha256-aVzuf3Ml2a0jBCuDbdJnYRBNABTUhT/f3u1tNymVxXY=";
+  };
+
+  appimageContents = appimageTools.extract {
+    inherit pname version src;
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    mv $out/bin/${pname}-${version} $out/bin/${pname}
+
+    install -m 444 -D ${appimageContents}/usr/share/applications/${pname}.desktop -t $out/share/applications
+    cp -r ${appimageContents}/usr/share/icons $out/share
+  '';
+
+  meta = with lib; {
+    description = "A launcher for the OpenGOAL Project to simplify usage and installation";
+    homepage = "https://github.com/open-goal/launcher";
+    license = licenses.isc;
+    maintainers = with maintainers; [ martfont ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "open-goal-launcher";
+  };
+}
