From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cartero: init at 1.2
Date: Wed, 06 Nov 2024 09:44:48 +0000
Message-ID: <353980.patch.ddc8657f140d@nixpkgs.nixlore.dev>
In-Reply-To: <353980@nixpkgs.nixlore.dev>
References: <353980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353980/commits/ddc8657f140db42cac0ef4d33e9988ebe86385d8
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cartero/package.nix | 71 +++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/ca/cartero/package.nix

diff --git a/pkgs/by-name/ca/cartero/package.nix b/pkgs/by-name/ca/cartero/package.nix
new file mode 100644
index 000000000000..6d2bcb7700ee
--- /dev/null
+++ b/pkgs/by-name/ca/cartero/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  meson,
+  ninja,
+  pkg-config,
+  cargo,
+  rustc,
+  blueprint-compiler,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  libxml2,
+  libadwaita,
+  gtksourceview5,
+  openssl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cartero";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "danirod";
+    repo = "cartero";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-fXFrxaqHgf7XWX1guySsaP6PxmAPwVxoPaEOTpz4OqY=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-hbByC2r48+Zm/On99m9VWj4TJi6aeM/km2vcfvMMz38=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+    blueprint-compiler
+    wrapGAppsHook4
+    desktop-file-utils
+    libxml2 # xmllint
+  ];
+
+  buildInputs = [
+    libadwaita
+    gtksourceview5
+    openssl
+  ];
+
+  meta = {
+    description = "Make HTTP requests and test APIs";
+    longDescription = ''
+      Cartero is a graphical HTTP client that can be used
+      as a developer tool to test web APIs and perform all
+      kind of HTTP requests to web servers. It is compatible
+      with any REST, SOAP or XML-RPC API and it supports
+      multiple request methods as well as attaching body
+      payloads to compatible requests.
+    '';
+    homepage = "https://cartero.danirod.es";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "cartero";
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.linux;
+  };
+})
