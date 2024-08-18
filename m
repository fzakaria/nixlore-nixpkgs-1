From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] andi: init at 0.14
Date: Sun, 18 Aug 2024 02:12:26 +0000
Message-ID: <335492.patch.b4fbaae278aa@nixpkgs.nixlore.dev>
In-Reply-To: <335492@nixpkgs.nixlore.dev>
References: <335492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335492/commits/b4fbaae278aab14ed2c69d4f96d2f6a35af1b3e3
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Efficient Estimation of Evolutionary Distances
https://github.com/evolbioinf/andi
---
 pkgs/by-name/an/andi/package.nix | 52 ++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/an/andi/package.nix

diff --git a/pkgs/by-name/an/andi/package.nix b/pkgs/by-name/an/andi/package.nix
new file mode 100644
index 000000000000..85b9cbdf5a13
--- /dev/null
+++ b/pkgs/by-name/an/andi/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  glib,
+  gsl,
+  libdivsufsort,
+  llvmPackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "andi";
+  version = "0.14";
+
+  src = fetchFromGitHub {
+    owner = "evolbioinf";
+    repo = "andi";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-tjQ9exFyqu/xnbUGpF6k0kE5C1D93kISjRErwHfjW9E=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    gsl
+    libdivsufsort
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ llvmPackages.openmp ];
+
+  configureFlags = [ (lib.enableFeature finalAttrs.finalPackage.doCheck "unit-tests") ];
+
+  nativeCheckInputs = [ glib ];
+
+  doCheck = true;
+
+  preCheck = ''
+    patchShebangs ./test
+  '';
+
+  meta = {
+    description = "Efficient Estimation of Evolutionary Distances";
+    homepage = "https://github.com/evolbioinf/andi";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ natsukium ];
+    mainProgram = "andi";
+    platforms = lib.platforms.all;
+  };
+})
