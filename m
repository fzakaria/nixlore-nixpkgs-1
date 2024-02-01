From: "yakrobat" <yakrobat@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] Move xppen to xppen-unwrapped
Date: Thu, 01 Feb 2024 22:51:55 +0000
Message-ID: <285660.patch.ad86c55047c3@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660/commits/ad86c55047c300c162c450f86ce9ee864e7c8df7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xppen-unwrapped/package.nix | 64 +++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/xp/xppen-unwrapped/package.nix

diff --git a/pkgs/by-name/xp/xppen-unwrapped/package.nix b/pkgs/by-name/xp/xppen-unwrapped/package.nix
new file mode 100644
index 000000000000..dfbabd4064dd
--- /dev/null
+++ b/pkgs/by-name/xp/xppen-unwrapped/package.nix
@@ -0,0 +1,64 @@
+{ stdenv
+, lib
+, fetchzip
+, autoPatchelfHook
+
+, libusb1
+, qt5
+, libGL
+}:
+stdenv.mkDerivation {
+  pname = "xppen-unwrapped";
+  version = "3.4.9";
+
+  src = fetchzip {
+    extension = "tar.gz";
+    url = "https://www.xp-pen.com/download/file.html?id=1936&pid=990&ext=gz";
+    hash = "sha256-A/dv6DpelH0NHjlGj32tKv37S+9q3F8cYByiYlMuqLg=";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook qt5.wrapQtAppsHook ];
+
+  buildInputs = [ qt5.full libusb1 libGL ];
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontCheck = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin $out/share/doc $out/usr/lib/pentablet
+
+    cp -r App/usr/share/. $out/share
+    cp -r App/usr/lib/pentablet/doc/. $out/share/doc
+    cp -r App/lib $out/lib
+
+    cp -r App/usr/lib/pentablet/. $out/bin/
+    cp -r $out/bin/conf $out/usr/lib/pentablet
+
+    rm $out/bin/PenTablet.sh
+    rm -r $out/bin/conf
+    rm -r $out/bin/doc
+    rm -r $out/bin/lib
+    rm -r $out/bin/platforms
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    sed -i 's#/usr/lib/pentablet#/var/lib/pentablet#g' $out/bin/PenTablet
+
+    substituteInPlace $out/share/applications/xppentablet.desktop \
+      --replace "/usr/lib/pentablet/PenTablet.sh" "PenTablet" \
+      --replace "/usr/share/icons/hicolor/256x256/apps/xppentablet.png" "xppentablet"
+  '';
+
+  meta = with lib; {
+    description = "XPPen driver";
+    homepage = "https://www.xp-pen.com/";
+    downloadPage = "https://www.xp-pen.com/download/";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ nasrally ];
+    mainProgram = "PenTablet";
+    platforms = platforms.linux;
+  };
+}
