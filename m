From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devhub: init at 0.120.0
Date: Thu, 04 Jul 2024 07:16:05 +0000
Message-ID: <324499.patch.9ae5c4310534@nixpkgs.nixlore.dev>
In-Reply-To: <324499@nixpkgs.nixlore.dev>
References: <324499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324499/commits/9ae5c43105344c59da47f6062106459c3fd9d507
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devhub/package.nix | 53 ++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/de/devhub/package.nix

diff --git a/pkgs/by-name/de/devhub/package.nix b/pkgs/by-name/de/devhub/package.nix
new file mode 100644
index 000000000000..60823638fe03
--- /dev/null
+++ b/pkgs/by-name/de/devhub/package.nix
@@ -0,0 +1,53 @@
+{ lib
+, stdenv
+, fetchurl
+, undmg
+, appimageTools
+}:
+let
+  pname = "devhub";
+  version = "0.102.0";
+  sources = {
+    x86_64-darwin = {
+      url = "https://github.com/devhubapp/devhub/releases/download/v${version}/DevHub-${version}.dmg";
+      hash = "sha256-1vNI++u9mssvCkVU/6tjVHmrPyEFwKlLbB113c+S1MI=";
+    };
+    x86_64-linux = {
+      url = "https://github.com/devhubapp/devhub/releases/download/v${version}/DevHub-${version}.AppImage";
+      hash = "sha256-KGIEM8+dNhUeIXhu1nuo78XA+EUXvLrYeaMHk+VY0sY=";
+    };
+  };
+
+  src = fetchurl (sources.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}"));
+  meta = {
+    homepage = "https://devhubapp.com/";
+    changelog = "https://github.com/devhubapp/devhub/releases/tag/v${version}";
+    description = "Desktop app to help you manage GitHub Notifications";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ByteSudoer ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = lib.attrNames sources;
+  };
+
+
+in
+if stdenv.isDarwin then
+  stdenv.mkDerivation
+  {
+    inherit pname version src meta;
+    nativeBuildInputs = [ undmg ];
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out/Applications"
+      install -D DevHub.app -t "$out/Applications"
+
+      runHook postInstall
+    '';
+
+  }
+else
+  appimageTools.wrapType2 {
+    inherit pname version src meta;
+
+  }
