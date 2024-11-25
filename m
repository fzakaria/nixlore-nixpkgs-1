From: "Bonus" <root@bonusplay.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bindiff: init at 8
Date: Mon, 25 Nov 2024 21:47:04 +0000
Message-ID: <359126.patch.1656872d6225@nixpkgs.nixlore.dev>
In-Reply-To: <359126@nixpkgs.nixlore.dev>
References: <359126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359126/commits/1656872d6225aaf8522c05a706e115d54336cf17
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bindiff/package.nix | 79 +++++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/bi/bindiff/package.nix

diff --git a/pkgs/by-name/bi/bindiff/package.nix b/pkgs/by-name/bi/bindiff/package.nix
new file mode 100644
index 000000000000..c9e73529e7cb
--- /dev/null
+++ b/pkgs/by-name/bi/bindiff/package.nix
@@ -0,0 +1,79 @@
+{
+  buildFHSEnv,
+  fetchurl,
+  dpkg,
+  makeWrapper,
+  lib,
+  stdenv,
+  jdk17,
+  fontconfig,
+  makeDesktopItem,
+}:
+let
+  version = "8";
+  meta = {
+    description = "Quickly find differences and similarities in disassembled code";
+    homepage = "https://zynamics.com/bindiff.html";
+    changelog = "https://github.com/google/bindiff/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ lib.maintainers.BonusPlay ];
+  };
+  desktopItem = makeDesktopItem {
+    name = "bindiff";
+    exec = "bindiff";
+    comment = meta.description;
+    desktopName = "BinDiff";
+    genericName = "BinDiff";
+    categories = [ "Development" ];
+    icon = "com-google-security-zynamics-bindiff";
+  };
+  pkg = stdenv.mkDerivation {
+    src = fetchurl {
+      url = "https://github.com/google/bindiff/releases/download/v${version}/bindiff_${version}_amd64.deb";
+      sha256 = "sha256-ghmQ45dKnfZzN5Q3DkhUhqwna6XXd6BrTr5XXwkvTdo=";
+    };
+    inherit version;
+    pname = "bindiff";
+
+    nativeBuildInputs = [
+      makeWrapper
+      dpkg
+    ];
+
+    dontBuild = true;
+
+    unpackPhase = ''
+      dpkg-deb -x "$src" ./
+    '';
+
+    installPhase = ''
+      mkdir -p "$out/usr" "$out/opt"
+      cp -a usr/* "$out/usr"
+      cp -a opt/* "$out/opt"
+      cp -a etc/* "$out/etc"
+    '';
+
+    postFixup = ''
+      wrapProgram $out/opt/bindiff/bin/bindiff \
+        --set JAVA_HOME ${jdk17.home} \
+        --chdir /opt/bindiff
+
+      wrapProgram $out/opt/bindiff/bin/bindiff_ui \
+        --set JAVA_HOME ${jdk17.home} \
+        --set FONTCONFIG_FILE ${fontconfig.out}/etc/fonts/fonts.conf \
+        --chdir /opt/bindiff
+    '';
+
+    inherit desktopItem;
+    inherit meta;
+  };
+in
+buildFHSEnv {
+  name = "bindiff";
+  targetPkgs = pkgs: [ pkg ];
+  runScript = "${pkg}/opt/bindiff/bin/bindiff";
+}
+// {
+  inherit (pkg) meta name;
+}
