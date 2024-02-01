From: "yakrobat" <yakrobat@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] xppen: init at 3.4.9
Date: Thu, 01 Feb 2024 22:51:53 +0000
Message-ID: <285660.patch.7fb703bbc9c0@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660/commits/7fb703bbc9c0a7914f626fe1ce65c1c369951af6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xppen/package.nix | 53 +++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/xp/xppen/package.nix

diff --git a/pkgs/by-name/xp/xppen/package.nix b/pkgs/by-name/xp/xppen/package.nix
new file mode 100644
index 000000000000..72b60ac9ad49
--- /dev/null
+++ b/pkgs/by-name/xp/xppen/package.nix
@@ -0,0 +1,53 @@
+{ stdenv
+, lib
+, fetchzip
+, libusb1
+, autoPatchelfHook
+, qt5
+, libGL
+}:
+stdenv.mkDerivation {
+  pname = "xppen";
+  version = "3.4.9";
+
+  src = fetchzip {
+    extension = "tar.gz";
+    url = "https://www.xp-pen.com/download/file.html?id=1936&pid=990&ext=gz";
+    hash = "sha256-A/dv6DpelH0NHjlGj32tKv37S+9q3F8cYByiYlMuqLg=";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  buildInputs = [ qt5.full libusb1 libGL ];
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontCheck = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin $out/share
+    cp -r App/usr/lib/pentablet/. $out/bin
+    rm $out/bin/PenTablet.sh
+    cp -r App/usr/share/. $out/share
+    rm -r $out/bin/lib
+    cp -r App/lib $out/lib
+    runHook postInstall
+  '';
+
+  postInstall = ''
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
