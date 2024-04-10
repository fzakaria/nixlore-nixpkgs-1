From: "Jonas Peterburs" <j.peterburs@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] jackbox-utility: init at 1.3.7+1
Date: Wed, 10 Apr 2024 20:15:26 +0000
Message-ID: <303197.patch.955bafa1a0f5@nixpkgs.nixlore.dev>
In-Reply-To: <303197@nixpkgs.nixlore.dev>
References: <303197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303197/commits/955bafa1a0f5dbd784cb942c17675417a22b66d2
X-GitHub-Login: jpeterburs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jackbox-utility/package.nix | 52 +++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ja/jackbox-utility/package.nix

diff --git a/pkgs/by-name/ja/jackbox-utility/package.nix b/pkgs/by-name/ja/jackbox-utility/package.nix
new file mode 100644
index 000000000000..5e6270395c59
--- /dev/null
+++ b/pkgs/by-name/ja/jackbox-utility/package.nix
@@ -0,0 +1,52 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+, unzip
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "jackbox-utility";
+  version = "1.3.7+1";
+
+  src = fetchurl {
+    url = "https://github.com/JackboxUtility/JackboxUtility/releases/download/${version}/JackboxUtility_Linux.zip";
+    hash = "sha256-fPLcbVqZ5rXkYRmBsOacwuJaIK47/JZMqsJRQTTsZRM=";
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/applications
+    unzip -d $out/bin $src
+    mv $out/bin/JackboxUtility $out/bin/${pname}
+    chmod +x $out/bin/${pname}
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    cat << EOF > $out/share/applications/${pname}.desktop
+      [Desktop Entry]
+      Version=${version}
+      Type=Application
+      Name=JackboxUtility
+      Exec=$out/bin/${pname}
+      Icon=$out/bin/data/flutter_assets/assets/logo.png
+      Terminal=false
+      Comment=An app to download patches and launch Jackbox games
+    EOF
+    chmod +x $out/share/applications/${pname}.desktop
+  '';
+
+  meta = with lib; {
+    description = "An app to download patches and launch Jackbox games ";
+    homepage = "https://github.com/JackboxUtility/JackboxUtility";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ jpeterburs ];
+    mainProgram = "jackbox-utility";
+  };
+}
