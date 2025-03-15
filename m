From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phoenixd: init at 0.5.0
Date: Sat, 15 Mar 2025 20:06:49 +0000
Message-ID: <390214.patch.fd66c8b638aa@nixpkgs.nixlore.dev>
In-Reply-To: <390214@nixpkgs.nixlore.dev>
References: <390214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390214/commits/fd66c8b638aa139a91bef9fe1e150c741d2f230d
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phoenixd/package.nix | 59 ++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/ph/phoenixd/package.nix

diff --git a/pkgs/by-name/ph/phoenixd/package.nix b/pkgs/by-name/ph/phoenixd/package.nix
new file mode 100644
index 000000000000..0fadbdf22b63
--- /dev/null
+++ b/pkgs/by-name/ph/phoenixd/package.nix
@@ -0,0 +1,59 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  unzip,
+  autoPatchelfHook,
+  libgcc,
+  libxcrypt-legacy,
+  zlib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "phoenixd";
+  version = "0.5.0";
+
+  suffix =
+    {
+      aarch64-darwin = "macos-arm64";
+      x86_64-darwin = "macos-x64";
+      x86_64-linux = "linux-x64";
+    }
+    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  src = fetchurl {
+    url = "https://github.com/ACINQ/phoenixd/releases/download/v${version}/phoenix-${version}-${suffix}.zip";
+    hash =
+      {
+        aarch64-darwin = "sha256-hfg/gca27t8psG1+7u5DvHCuQDQJou6Fp3+ySaz+MXc=";
+        x86_64-darwin = "sha256-qpwkt2rbilpQVmAkl6Q4XyecSzayzYb1k5H5ur7SItk=";
+        x86_64-linux = "sha256-lshsJQ9km8C+KDtp1nQiK8h7LJN3A8GlGN6Yhb3VPtk=";
+      }
+      .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+  };
+
+  nativeBuildInputs = [ unzip ] ++ lib.optionals stdenv.isLinux [ autoPatchelfHook ];
+
+  buildInputs = lib.optionals stdenv.isLinux [
+    libgcc # provides libgcc_s.so.1
+    libxcrypt-legacy # provides libcrypt.so.1
+    zlib # provides libz.so.1
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp phoenix{-cli,d} $out/bin/
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Server equivalent of the popular Phoenix wallet for mobile";
+    homepage = "https://phoenix.acinq.co/server";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ prusnak ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
