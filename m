From: "Felix Uhl" <github@mail.felix-uhl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinentry-kwallet: init at 3.03
Date: Tue, 24 Sep 2024 20:25:36 +0000
Message-ID: <344299.patch.ec1df1448a4e@nixpkgs.nixlore.dev>
In-Reply-To: <344299@nixpkgs.nixlore.dev>
References: <344299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344299/commits/ec1df1448a4e2abee98256b3895b7e708ad4183f
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pinentry-kwallet is a pinentry program for GnuPG that uses KWallet to
store passphrases. This allows automatically unlocking GnuPG keys on
login. This package is a thin wrapper that symlinks to the
pinentry-kwallet binary in the kwalletcli package to make it compatible
with the `programs.gnupg.agent.pinentryPackage` option in NixOS.
---
 pkgs/by-name/pi/pinentry-kwallet/package.nix | 29 ++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/pi/pinentry-kwallet/package.nix

diff --git a/pkgs/by-name/pi/pinentry-kwallet/package.nix b/pkgs/by-name/pi/pinentry-kwallet/package.nix
new file mode 100644
index 000000000000..b5aca23d9501
--- /dev/null
+++ b/pkgs/by-name/pi/pinentry-kwallet/package.nix
@@ -0,0 +1,29 @@
+{ stdenv, kwalletcli }:
+stdenv.mkDerivation {
+  pname = "pinentry-kwallet";
+  version = kwalletcli.version;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    ln -s ${kwalletcli}/bin/pinentry-kwallet $out/bin/pinentry-kwallet
+  '';
+
+  dontUnpack = true;
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontCheck = true;
+  dontFixup = true;
+
+  meta = {
+    description = "Pinentry program for GnuPG that uses KWallet to store passphrases";
+    longDescription = ''
+      pinentry-kwallet is a pinentry program for GnuPG that uses KWallet to store passphrases.
+      This allows automatically unlocking GnuPG keys on login. This package is a thin wrapper
+      that symlinks to the pinentry-kwallet binary in the kwalletcli package to make it compatible
+      with the `programs.gnupg.agent.pinentryPackage` option in NixOS.
+    '';
+    mainProgram = "pinentry-kwallet";
+    inherit (kwalletcli.meta) homepage license maintainers;
+  };
+}
