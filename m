From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotenberg: init at 7.9.2
Date: Tue, 14 Nov 2023 10:15:41 +0000
Message-ID: <267419.patch.3b906adfd9be@nixpkgs.nixlore.dev>
In-Reply-To: <267419@nixpkgs.nixlore.dev>
References: <267419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267419/commits/3b906adfd9be0f3de5aa9d94a0fb25f4bfd95d6f
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotenberg/package.nix | 52 +++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/go/gotenberg/package.nix

diff --git a/pkgs/by-name/go/gotenberg/package.nix b/pkgs/by-name/go/gotenberg/package.nix
new file mode 100644
index 000000000000..1d178c391024
--- /dev/null
+++ b/pkgs/by-name/go/gotenberg/package.nix
@@ -0,0 +1,52 @@
+{ lib
+, buildGoModule
+, chromium
+, fetchFromGitHub
+, go
+, libreoffice
+, makeWrapper
+, pdftk
+, qpdf
+, unoconv
+}:
+
+buildGoModule rec {
+  pname = "gotenberg";
+  version = "7.9.2";
+
+  src = fetchFromGitHub {
+    owner = "gotenberg";
+    repo = "gotenberg";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-WOmKuK9pcqGUpojakQfLIVbbEOtxiwjySz8iUbj2k9g=";
+  };
+
+  vendorHash = "sha256-zdpeCdk1BD1vdc8c48xf5z7u8S7gaT6AWTC5ArgfpBk=";
+
+  doCheck = false;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/gotenberg/gotenberg/v7/cmd.Version=${version}"
+  ];
+
+  preFixup = ''
+    wrapProgram $out/bin/gotenberg \
+      --set CHROMIUM_BIN_PATH "${chromium}/bin/chromium" \
+      --set LIBREOFFICE_BIN_PATH "${libreoffice}/lib/libreoffice/program/soffice.bin" \
+      --set PDFTK_BIN_PATH "${pdftk}/bin/pdftk" \
+      --set QPDF_BIN_PATH "${qpdf}/bin/qpdf" \
+      --set UNOCONV_BIN_PATH "${unoconv}/bin/unoconv"
+  '';
+
+  meta = with lib; {
+    description = "Converts numerous document formats into PDF files";
+    homepage = "https://github.com/gotenberg/gotenberg";
+    license = licenses.mit;
+    maintainers = with maintainers; [ elohmeier ];
+  };
+}
+
