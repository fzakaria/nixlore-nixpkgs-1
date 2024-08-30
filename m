From: "cipher-clone" <cipher.clone@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] passhole: init at 1.10.0
Date: Fri, 30 Aug 2024 10:20:06 +0000
Message-ID: <338373.patch.739b5e739615@nixpkgs.nixlore.dev>
In-Reply-To: <338373@nixpkgs.nixlore.dev>
References: <338373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338373/commits/739b5e7396157308254f6f7680b755744bd9867e
X-GitHub-Login: cipher-clone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/passhole/package.nix | 68 ++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/pa/passhole/package.nix

diff --git a/pkgs/by-name/pa/passhole/package.nix b/pkgs/by-name/pa/passhole/package.nix
new file mode 100644
index 000000000000..d2a1378afa1a
--- /dev/null
+++ b/pkgs/by-name/pa/passhole/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  fetchPypi,
+  fetchurl,
+  python3,
+  stdenv,
+}:
+let
+  pname = "passhole";
+  version = "1.10.0";
+
+  pykeepass-cache = python3.pkgs.buildPythonPackage {
+    pname = "pykeepass-cache";
+    version = "2.0.3";
+    src = fetchurl {
+      url = "https://files.pythonhosted.org/packages/48/55/463eb873b9ef80fc8309d1683ab01d1d8fb896b2631550e83e26d7e88dae/pykeepass-cache-2.0.3.tar.gz";
+      hash = "sha256-fzb+qC8dACPr+V31DV50ElHzIePdXMX6TtepTY6fYeg=";
+    };
+
+    dependencies = with python3.pkgs; [
+      pykeepass
+      rpyc
+      python-daemon
+    ];
+  };
+
+  passhole = python3.pkgs.buildPythonPackage rec {
+    inherit pname version;
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "sha256-3pNxhqmkw8tO0wVBuZnua64HJrEpyeNSAKiAMsM4oVY=";
+    };
+
+    dependencies =
+      with python3.pkgs;
+      [
+        pynput
+        pykeepass
+        colorama
+        future
+        pyotp
+        qrcode
+      ]
+      ++ [ pykeepass-cache ];
+
+    doCheck = true;
+    checkPhase = ''
+      ${python3}/bin/python test/tests.py
+    '';
+  };
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  src = passhole;
+  installPhase = ''
+    mkdir $out
+    cp -rv ${passhole}/bin $out
+  '';
+
+  meta = with lib; {
+    description = "Secure hole for your passwords (KeePass CLI)";
+    homepage = "https://github.com/Evidlo/passhole";
+    license = licenses.gpl3;
+    platforms = platforms.x86_64;
+    maintainers = with maintainers; [ cipher-clone ];
+  };
+}
