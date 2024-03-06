From: "Erik Villarreal Gallardo" <evillareal@wattwin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nosqlbooster4mongo: init at 8.1.7
Date: Wed, 06 Mar 2024 22:42:18 +0000
Message-ID: <293885.patch.ee4cbb965ed4@nixpkgs.nixlore.dev>
In-Reply-To: <293885@nixpkgs.nixlore.dev>
References: <293885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293885/commits/ee4cbb965ed474c95673785131c2f73c646c150a
X-GitHub-Login: LynxEko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/no/nosqlbooster4mongo/package.nix | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/no/nosqlbooster4mongo/package.nix

diff --git a/pkgs/by-name/no/nosqlbooster4mongo/package.nix b/pkgs/by-name/no/nosqlbooster4mongo/package.nix
new file mode 100644
index 000000000000..4deba6969364
--- /dev/null
+++ b/pkgs/by-name/no/nosqlbooster4mongo/package.nix
@@ -0,0 +1,53 @@
+{
+  appimageTools,
+  lib,
+  fetchurl,
+  jdk21,
+  stdenv,
+  _7zz
+}:
+let
+  pname = "nosqlbooster4mongo";
+  version = "8.1.7";
+  src = fetchurl {
+    url = "https://s3.nosqlbooster.com/download/releasesv8/nosqlbooster4mongo-${version}.AppImage";
+    hash = "sha256-W1kODb52jOmjwW4sam1Uf284Z/OBClRMybVL/B8LEkw=";
+  };
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+
+in appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraPkgs = pkgs: (appimageTools.defaultFhsEnvArgs.multiPkgs pkgs) ++ [
+    # Required to run DynamoDB locally
+    pkgs.xorg.libXtst
+    pkgs.libnotify
+    pkgs.gnome2.GConf
+  ];
+
+  extraInstallCommands = let
+    appimageContents = appimageTools.extract {
+      inherit pname version src;
+    };
+  in ''
+    mkdir -p $out/share/applications $out/share/pixmaps
+    mv $out/bin/${pname}-${version} $out/bin/${pname}
+
+    # Install XDG Desktop file and its icon
+    install -Dm444 ${appimageContents}/${pname}.desktop -t $out/share/applications
+    install -Dm444 ${appimageContents}/${pname}.png -t $out/share/pixmaps
+
+    # Replace wrong exec statement in XDG Desktop file
+    substituteInPlace $out/share/applications/${pname}.desktop \
+        --replace 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'
+  '';
+
+  meta = {
+    description = "Shell-centric GUI tool for MongoDB";
+    homepage = "https://nosqlbooster.com/home";
+    changelog = "https://nosqlbooster.com/blog/announcing-nosqlbooster-81/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ lynxeko ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
