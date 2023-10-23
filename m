From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-material-color: init at 0.2.1
Date: Mon, 23 Oct 2023 21:50:21 +0000
Message-ID: <263035.patch.84e4cf81304c@nixpkgs.nixlore.dev>
In-Reply-To: <263035@nixpkgs.nixlore.dev>
References: <263035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263035/commits/84e4cf81304cae73b8af3c952520e30912ebdf1c
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fc/fcitx5-material-color/package.nix      | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/fc/fcitx5-material-color/package.nix

diff --git a/pkgs/by-name/fc/fcitx5-material-color/package.nix b/pkgs/by-name/fc/fcitx5-material-color/package.nix
new file mode 100644
index 000000000000..3959f4b3eaab
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-material-color/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "fcitx5-material-color";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "hosxy";
+    repo = "fcitx5-material-color";
+    rev = version;
+    hash = "sha256-i9JHIJ+cHLTBZUNzj9Ujl3LIdkCllTWpO1Ta4OT1LTc=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    find . -type f -name 'theme-*.conf' -exec install -m444 -Dt $out/share/fcitx5/themes/Material-Color/ {} \;
+    find . -type f -name '*.png' -exec install -m444 -Dt $out/share/fcitx5/themes/Material-Color/ {} \;
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Fcitx5 theme using material colors";
+    homepage = "https://github.com/hosxy/fcitx5-material-color";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ h7x4 ];
+    platforms = platforms.all;
+  };
+}
