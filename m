From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpd: init at R117-15572.B
Date: Sat, 28 Oct 2023 06:54:09 +0000
Message-ID: <263902.patch.ccc9c2732870@nixpkgs.nixlore.dev>
In-Reply-To: <263902@nixpkgs.nixlore.dev>
References: <263902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263902/commits/ccc9c2732870c825284d85e74a129e7dd2619727
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vpd` is tool from the ChromiumOS project for reading product
data/configuration from firmware files. In addition to ChromiumOS
devices, this tool is generally useful for devices using coreboot.
---
 pkgs/by-name/vp/vpd/package.nix | 41 +++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/vp/vpd/package.nix

diff --git a/pkgs/by-name/vp/vpd/package.nix b/pkgs/by-name/vp/vpd/package.nix
new file mode 100644
index 000000000000..817e5e67533b
--- /dev/null
+++ b/pkgs/by-name/vp/vpd/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, stdenv
+, fetchFromGitiles
+, libuuid
+, makeWrapper
+, flashrom
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vpd";
+  version = "R117-15572.B";
+
+  src = fetchFromGitiles {
+    url = "https://chromium.googlesource.com/chromiumos/platform/vpd/";
+    rev = "0827891b4ea45375ca3d9fd395d3161bbd65144e";
+    hash = "sha256-7840GSQU7g0Mtq96avpJ2QM60xF9QyYmSLgRhDTfjk8=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ libuuid ];
+
+  buildFlags = [ "VERSION=release-${finalAttrs.version}" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm0755 --target-directory=$out/bin vpd
+    wrapProgram $out/bin/vpd --prefix PATH : ${lib.makeBinPath [ flashrom ]}
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "ChromiumOS Vital Product Data tooling for firmware images";
+    homepage = "https://chromium.googlesource.com/chromiumos/platform/vpd/";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ jmbaur ];
+    mainProgram = "vpd";
+    platforms = platforms.linux;
+  };
+})
