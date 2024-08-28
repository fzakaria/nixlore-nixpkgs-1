From: "Enric Morales" <me@enric.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitrokey-start-firmware: init at 13
Date: Wed, 28 Aug 2024 15:31:29 +0000
Message-ID: <337956.patch.67c19cf1f7b1@nixpkgs.nixlore.dev>
In-Reply-To: <337956@nixpkgs.nixlore.dev>
References: <337956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337956/commits/67c19cf1f7b1b3ead6ec4bced856fac9514421eb
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Simon Bruder <simon@sbruder.de>
Co-authored-by: Abdullah Imad <me@imad.nyc>
Co-authored-by: Alberto Merino <amerinor01@gmail.com>
Co-authored-by: Enric Morales <me@enric.me>
Co-authored-by: Jack Leightcap <jack@leightcap.com>
Co-authored-by: Roland Coeurjoly <rolandcoeurjoly@gmail.com>
---
 .../ni/nitrokey-start-firmware/package.nix    | 59 +++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/ni/nitrokey-start-firmware/package.nix

diff --git a/pkgs/by-name/ni/nitrokey-start-firmware/package.nix b/pkgs/by-name/ni/nitrokey-start-firmware/package.nix
new file mode 100644
index 000000000000..f4b20b56ea71
--- /dev/null
+++ b/pkgs/by-name/ni/nitrokey-start-firmware/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gcc-arm-embedded,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nitrokey-start-firmware";
+  version = "13";
+
+  src = fetchFromGitHub {
+    owner = "Nitrokey";
+    repo = "nitrokey-start-firmware";
+    rev = "RTM.${finalAttrs.version}";
+    hash = "sha256-POW1d/fgOyYa7127FSTCtHGyMWYzKW0qqA1WUyvNc3w=";
+    fetchSubmodules = true;
+  };
+
+  sourceRoot = "source/src";
+
+  postPatch = ''
+    patchShebangs configure
+  '';
+
+  # Avoid additional arguments are added to configureFlags
+  configurePlatforms = [ ];
+
+  # from release/Makefile
+  configureFlags = [
+    "--target=NITROKEY_START-g"
+    "--vidpid=20a0:4211"
+    "--enable-factory-reset"
+    "--enable-certdo"
+  ];
+
+  nativeBuildInputs = [ gcc-arm-embedded ];
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir $out
+    cp build/gnuk.{bin,hex} $out/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Firmware for the Nitrokey Start device";
+    homepage = "https://github.com/Nitrokey/nitrokey-start-firmware";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      amerino
+      imadnyc
+      kiike
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
