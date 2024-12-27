From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] daisydisk: init at 4.30
Date: Fri, 27 Dec 2024 18:03:28 +0000
Message-ID: <368602.patch.88d1dc0d4901@nixpkgs.nixlore.dev>
In-Reply-To: <368602@nixpkgs.nixlore.dev>
References: <368602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368602/commits/88d1dc0d49012ed290bb95c715e7e2b50a737b0d
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daisydisk/package.nix | 60 +++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/da/daisydisk/package.nix

diff --git a/pkgs/by-name/da/daisydisk/package.nix b/pkgs/by-name/da/daisydisk/package.nix
new file mode 100644
index 000000000000..9ee74970ce10
--- /dev/null
+++ b/pkgs/by-name/da/daisydisk/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  curl,
+  cacert,
+  xmlstarlet,
+  common-updater-scripts,
+  writeShellApplication,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "daisydisk";
+  version = "4.30";
+
+  src = fetchzip {
+    url = "https://daisydiskapp.com/download/DaisyDisk.zip";
+    hash = "sha256-4nVD5FXj0Ol+QQ7NYUxGH3DzkXEpTawJoZpUgdIUNVY=";
+    stripRoot = false;
+  };
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    mv DaisyDisk.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "daisydisk-update-script";
+    runtimeInputs = [
+      curl
+      cacert
+      xmlstarlet
+      common-updater-scripts
+    ];
+    text = ''
+      url="https://daisydiskapp.com/downloads/appcastFeed.php"
+      version=$(curl -s "$url" |  xmlstarlet sel -t -v 'rss/channel/item[1]/enclosure/@sparkle:version' -n)
+      update-source-version daisydisk "$version"
+    '';
+  });
+
+  meta = {
+    description = "Find out what’s taking up your disk space and recover it in the most efficient and easy way";
+    homepage = "https://daisydiskapp.com/";
+    changelog = "https://daisydiskapp.com/releases";
+    license = [ lib.licenses.unfree ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ DimitarNestorov ];
+    platforms = lib.platforms.darwin;
+  };
+})
