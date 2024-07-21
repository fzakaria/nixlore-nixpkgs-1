From: "mimvoid" <mimvoid@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oswald: init at 4.103
Date: Sun, 21 Jul 2024 02:14:08 +0000
Message-ID: <328803.patch.3c54f600156f@nixpkgs.nixlore.dev>
In-Reply-To: <328803@nixpkgs.nixlore.dev>
References: <328803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328803/commits/3c54f600156ffe49559e4e66f1366111a5bf106c
X-GitHub-Login: mimvoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/oswald/package.nix | 36 ++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/os/oswald/package.nix

diff --git a/pkgs/by-name/os/oswald/package.nix b/pkgs/by-name/os/oswald/package.nix
new file mode 100644
index 000000000000..13008e7b337b
--- /dev/null
+++ b/pkgs/by-name/os/oswald/package.nix
@@ -0,0 +1,36 @@
+{ lib, stdenvNoCC, fetchFromGitHub }:
+
+stdenvNoCC.mkDerivation {
+  pname = "oswald";
+  version = "4.103";
+
+  src = fetchFromGitHub {
+    owner = "googlefonts";
+    repo = "OswaldFont";
+    rev = "89795261ac9eeb9aa8cd99f43982c4e4b0e53261";
+    hash = "sha256-yoUduWHuuKDQaJnQ+CgeMw1vp2lgn/OVPokSDzEU7yk=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 fonts/ttf/*.ttf -t $out/share/fonts/truetype
+    install -Dm444 fonts/variable/*.ttf -t $out/share/fonts/variable
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Reworking of the classic gothic typeface style";
+    longDescription = ''
+      Oswald is a reworking of the classic gothic typeface style
+      historically represented by designs such as 'Alternate Gothic'.
+      The characters of Oswald have been re-drawn and reformed to
+      better fit the pixel grid of standard digital screens.
+    '';
+    homepage = "https://github.com/googlefonts/OswaldFont";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ mimvoid ];
+  };
+}
