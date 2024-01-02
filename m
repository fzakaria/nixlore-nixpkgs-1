From: "kmogged" <22965352+kmogged@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] buckets: init at 0.71.1 https://www.budgetwithbuckets.com/changelog/
Date: Tue, 02 Jan 2024 03:35:01 +0000
Message-ID: <278182.patch.3acdd844e48f@nixpkgs.nixlore.dev>
In-Reply-To: <278182@nixpkgs.nixlore.dev>
References: <278182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278182/commits/3acdd844e48f928e8870d2e6107eecba6161a408
X-GitHub-Login: kmogged
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buckets/package.nix | 45 +++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/bu/buckets/package.nix

diff --git a/pkgs/by-name/bu/buckets/package.nix b/pkgs/by-name/bu/buckets/package.nix
new file mode 100644
index 000000000000..2c94f6e5971e
--- /dev/null
+++ b/pkgs/by-name/bu/buckets/package.nix
@@ -0,0 +1,45 @@
+{
+  fetchurl,
+  appimageTools,
+  lib,
+  makeWrapper,
+}:
+
+let
+  pname          = "buckets";
+  version        = "0.71.1";
+  name           = "Buckets-${version}";
+  nameExecutable = pname;
+  src = fetchurl {
+    url    = "https://github.com/buckets/application/releases/download/v${version}/${name}.AppImage";
+    name   = "${name}.AppImage";
+    sha256 = "16cjb4xbxgxjj4ci560ygd9y295wvckh1dfhvk1kpisg2dz94krq";
+  };
+  appimageContents = appimageTools.extractType2 { inherit name src; };
+in
+appimageTools.wrapType2 {
+  inherit name src;
+  extraPkgs = pkgs: (appimageTools.defaultFhsEnvArgs.multiPkgs pkgs)
+    ++ [ pkgs.libsodium ];
+  extraInstallCommands = ''
+    mv $out/bin/${name} $out/bin/${pname}
+    source "${makeWrapper}/nix-support/setup-hook"
+    wrapProgram $out/bin/${pname}
+    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/${pname}.desktop \
+        --replace 'Exec=AppRun' 'Exec=${pname}'
+    for size in 16 32 48 64 128 256 512; do
+        install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/''${size}x''${size}/apps/${pname}.png \
+          $out/share/icons/hicolor/''${size}x''${size}/apps/${pname}.png
+    done
+  '';
+
+  meta = with lib; {
+    description = "Private family budgeting app";
+    homepage    = "https://www.budgetwithbuckets.com/";
+    license     = licenses.unfree;
+    maintainers = with maintainers; [ kmogged ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
+
