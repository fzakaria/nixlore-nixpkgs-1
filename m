From: "Jamis Hartley" <jamman98@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pyfa: init at 2.58.2
Date: Tue, 16 Apr 2024 06:54:14 +0000
Message-ID: <304464.patch.b2c66c821b38@nixpkgs.nixlore.dev>
In-Reply-To: <304464@nixpkgs.nixlore.dev>
References: <304464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304464/commits/b2c66c821b38726408130d9af50ee0a10fb4b6c5
X-GitHub-Login: Sheemap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyfa/package.nix | 41 ++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/py/pyfa/package.nix

diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
new file mode 100644
index 000000000000..73d8e4379fa0
--- /dev/null
+++ b/pkgs/by-name/py/pyfa/package.nix
@@ -0,0 +1,41 @@
+{
+  fetchurl,
+  appimageTools,
+  lib,
+}:
+let
+  pname = "pyfa";
+  version = "2.58.2";
+
+  src = fetchurl {
+    url = "https://github.com/pyfa-org/Pyfa/releases/download/v${version}/${pname}-v${version}-linux.AppImage";
+    hash = "sha256-CSCKfNHuTfSfTibZFNbvyD3IUTJPm8pGqITD7peSrA8=";
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+  extraPkgs = pkgs: [ pkgs.libnotify ];
+  extraInstallCommands =
+    let
+      contents = appimageTools.extract { inherit pname version src; };
+    in
+    ''
+      mv $out/bin/${pname}-${version} $out/bin/${pname}
+
+      install -m 444 -D ${contents}/pyfa.desktop -t $out/share/applications
+
+      substituteInPlace $out/share/applications/pyfa.desktop \
+        --replace "Exec=usr/bin/python3.11" "Exec=${pname}"
+
+      cp -r ${contents}/usr/share/* $out/share
+    '';
+
+  meta = with lib; {
+    description = "Python fitting assistant, cross-platform fitting tool for EVE Online";
+    homepage = "https://github.com/pyfa-org/Pyfa";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ sheemap ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "pyfa";
+  };
+}
