From: "Dominic Shelton" <frogamic@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bluesnooze: init at 1.2
Date: Tue, 14 Nov 2023 12:15:56 +0000
Message-ID: <267438.patch.cd60f0384515@nixpkgs.nixlore.dev>
In-Reply-To: <267438@nixpkgs.nixlore.dev>
References: <267438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267438/commits/cd60f0384515e96e73a282757bb4bbb41b6636e7
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluesnooze/package.nix | 32 ++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/bl/bluesnooze/package.nix

diff --git a/pkgs/by-name/bl/bluesnooze/package.nix b/pkgs/by-name/bl/bluesnooze/package.nix
new file mode 100644
index 000000000000..722b08a70658
--- /dev/null
+++ b/pkgs/by-name/bl/bluesnooze/package.nix
@@ -0,0 +1,32 @@
+{ lib
+, stdenvNoCC
+, fetchzip
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "bluesnooze";
+  version = "1.2";
+
+  src = fetchzip {
+    url = "https://github.com/odlp/${finalAttrs.pname}/releases/download/v${finalAttrs.version}/Bluesnooze.zip";
+    hash = "sha256-ROGYzErQH2eRli2ccxv/859wMBd4WncEonY+2QR/G7w=";
+    stripRoot = false;
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r $src/Bluesnooze.app $out/Applications/
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Bluesnooze prevents your sleeping Mac from connecting to Bluetooth accessories. Sleeping Mac = Bluetooth off";
+    homepage = "https://github.com/odlp/bluesnooze";
+    license = licenses.mit;
+    maintainers = [ maintainers.frogamic ];
+    platforms = platforms.darwin;
+  };
+})
