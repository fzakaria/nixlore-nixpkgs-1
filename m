From: "imad.nyc" <me@imad.nyc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitrokey-pro: init at 0.15
Date: Thu, 22 Aug 2024 16:46:25 +0000
Message-ID: <336572.patch.de47906e295b@nixpkgs.nixlore.dev>
In-Reply-To: <336572@nixpkgs.nixlore.dev>
References: <336572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336572/commits/de47906e295b9e233e9447d432f6fcf4aab51775
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nitrokey-pro/package.nix | 53 ++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ni/nitrokey-pro/package.nix

diff --git a/pkgs/by-name/ni/nitrokey-pro/package.nix b/pkgs/by-name/ni/nitrokey-pro/package.nix
new file mode 100644
index 000000000000..d2bcc28f9c0a
--- /dev/null
+++ b/pkgs/by-name/ni/nitrokey-pro/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3,
+  srecord,
+  gcc-arm-embedded,
+}:
+
+stdenv.mkDerivation (prev: {
+  pname = "nitrokey-pro-firmware";
+  version = "0.15";
+
+  src = fetchFromGitHub {
+    owner = "Nitrokey";
+    # We don't use pname here but follow the patterns here instead
+    # https://github.com/NixOS/nixpkgs/pull/240569#discussion_r1249055170
+    repo = "nitrokey-pro-firmware";
+    rev = "v${prev.version}";
+    sha256 = "sha256-q+kbEOLA05xR6weAWDA1hx4fVsaN9UNKiOXGxPRfXuI=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    substituteInPlace build/gcc/dfu.mk \
+      --replace-fail "git submodule update --init --recursive" "" \
+      --replace-fail '$(shell git describe)' "v${prev.version}"
+
+    patchShebangs dapboot/libopencm3/scripts
+  '';
+
+  nativeBuildInputs = [
+    gcc-arm-embedded
+    python3
+    srecord
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D build/gcc/bootloader.hex $out/bootloader.hex
+    install -D build/gcc/nitrokey-pro-firmware.hex $out/firmware.hex
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Firmware for the Nitrokey Pro device";
+    homepage = "https://github.com/Nitrokey/nitrokey-pro-firmware";
+    license = licenses.gpl3Plus;
+		maintainers = with maintainers; [ imadnyc jleightcap kiike rcoeurjoly ];
+		platforms = [ "armv7l-linux" ];
+  };
+})
+
