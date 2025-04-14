From: "Masrkai" <118424417+Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jsql-injection: init at 0.112
Date: Mon, 14 Apr 2025 07:52:47 +0000
Message-ID: <398510.patch.c09e3fbf3423@nixpkgs.nixlore.dev>
In-Reply-To: <398510@nixpkgs.nixlore.dev>
References: <398510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398510/commits/c09e3fbf3423f8c04b12796315867099c72e1f40
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsql-injection/package.nix | 88 ++++++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/js/jsql-injection/package.nix

diff --git a/pkgs/by-name/js/jsql-injection/package.nix b/pkgs/by-name/js/jsql-injection/package.nix
new file mode 100644
index 000000000000..53773085531a
--- /dev/null
+++ b/pkgs/by-name/js/jsql-injection/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+
+  jre,
+
+  fetchurl,
+  stdenvNoCC,
+
+  makeDesktopItem,
+  makeBinaryWrapper,
+
+  copyDesktopItems,
+  nix-update-script,
+}:
+
+let
+  pname = "jsql-injection";
+  version = "0.112";
+
+  icon = fetchurl {
+    url = "https://www.kali.org/tools/jsql/images/jsql-logo.svg";
+    hash = "sha256-qjr+9gMGSdYqDT2SZFt4i3vISrMjqvAlBTt7U6raTLc=";
+  };
+in
+stdenvNoCC.mkDerivation {
+  inherit
+    pname
+    version
+    ;
+
+  src = fetchurl {
+    url = "https://github.com/ron190/jsql-injection/releases/download/v${version}/jsql-injection-v${version}.jar";
+    hash = "sha256-7zBcgEOkncVICnkzeX/nXeCVL8pADE3+6ZittZI22K8=";
+  };
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    copyDesktopItems
+  ];
+
+  dontUnpack = true;
+  passthru.updateScript = nix-update-script { };
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      desktopName = "jSQL Injection";
+      exec = pname;
+      icon = pname;
+      comment = "Java tool for automatic SQL database injection";
+      categories = [
+        "Development"
+        "Security"
+      ];
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    # Create necessary directories
+    mkdir -p $out/share/{applications,${pname}}
+    mkdir -p $out/bin
+
+    # Install the JAR file
+    cp $src $out/share/${pname}/${pname}.jar
+
+    # Create wrapper
+    makeWrapper ${lib.getExe jre} $out/bin/jsql-injection \
+      --add-flags "-jar $out/share/${pname}/${pname}.jar"
+
+    # Install icon
+    install -Dm444 ${icon} $out/share/icons/hicolor/scalable/apps/${pname}.svg
+
+    runHook postInstall
+  '';
+
+  meta = {
+    changelog = "https://github.com/ron190/jsql-injection/releases/tag/v${version}";
+    homepage = "https://github.com/ron190/jsql-injection";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    description = "Java tool for automatic SQL database injection";
+    mainProgram = "jsql-injection";
+    maintainers = with lib.maintainers; [ Masrkai ];
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.unix;
+  };
+}
