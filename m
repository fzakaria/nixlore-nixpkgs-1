From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtk_uartboot: init at 0.1.1
Date: Thu, 08 Aug 2024 16:39:49 +0000
Message-ID: <333260.patch.8b25590a258b@nixpkgs.nixlore.dev>
In-Reply-To: <333260@nixpkgs.nixlore.dev>
References: <333260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333260/commits/8b25590a258b79630c6019bc99a333bc0fff7922
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/mt/mtk_uartboot/package.nix | 31 ++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/mt/mtk_uartboot/package.nix

diff --git a/pkgs/by-name/mt/mtk_uartboot/package.nix b/pkgs/by-name/mt/mtk_uartboot/package.nix
new file mode 100644
index 000000000000..34549bb688fa
--- /dev/null
+++ b/pkgs/by-name/mt/mtk_uartboot/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenv,
+  darwin,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mtk-uartboot";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "981213";
+    repo = "mtk_uartboot";
+    rev = "refs/v${version}";
+    hash = "sha256-mwwm2TVBfOEqvQIP0Vl4Q2SkcZxX1JP7rShmjaY+pWE=";
+  };
+
+  cargoHash = "sha256-At+HkvHcn6kAkSxBqFlaxUTZ7Xuy2lARMFQ2i6uybSk=";
+
+  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.IOKit ];
+
+  meta = with lib; {
+    description = "third-party tool to load and execute binaries over UART for Mediatek SoCs";
+    homepage = "https://github.com/981213/mtk_uartboot";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ matthewcroughan ];
+    mainProgram = "mtk_uartboot";
+  };
+}
