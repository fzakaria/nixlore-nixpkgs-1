From: "iliana etaoin" <iliana@buttslol.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aws-kms-pkcs11: init at 0.0.11
Date: Thu, 21 Dec 2023 07:16:25 +0000
Message-ID: <275779.patch.290fbb559635@nixpkgs.nixlore.dev>
In-Reply-To: <275779@nixpkgs.nixlore.dev>
References: <275779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275779/commits/290fbb559635119216cd226dd859d3876855e512
X-GitHub-Login: iliana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aw/aws-kms-pkcs11/fix-up-includes.patch   | 13 +++++++
 pkgs/by-name/aw/aws-kms-pkcs11/package.nix    | 39 +++++++++++++++++++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/aw/aws-kms-pkcs11/fix-up-includes.patch
 create mode 100644 pkgs/by-name/aw/aws-kms-pkcs11/package.nix

diff --git a/pkgs/by-name/aw/aws-kms-pkcs11/fix-up-includes.patch b/pkgs/by-name/aw/aws-kms-pkcs11/fix-up-includes.patch
new file mode 100644
index 000000000000..c00d54854de6
--- /dev/null
+++ b/pkgs/by-name/aw/aws-kms-pkcs11/fix-up-includes.patch
@@ -0,0 +1,13 @@
+diff --git a/pkcs11_compat.h b/pkcs11_compat.h
+index 485c4e0..638eae7 100644
+--- a/pkcs11_compat.h
++++ b/pkcs11_compat.h
+@@ -9,7 +9,7 @@
+ #define __PKCS11_COMPAT_H__
+ 
+ #include <stdbool.h>
+-#include <pkcs11.h>
++#include <p11-kit/pkcs11.h>
+ 
+ #ifndef CK_NULL_PTR
+ #define CK_NULL_PTR NULL
diff --git a/pkgs/by-name/aw/aws-kms-pkcs11/package.nix b/pkgs/by-name/aw/aws-kms-pkcs11/package.nix
new file mode 100644
index 000000000000..0d0572733579
--- /dev/null
+++ b/pkgs/by-name/aw/aws-kms-pkcs11/package.nix
@@ -0,0 +1,39 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, aws-sdk-cpp
+, json_c
+, openssl
+, p11-kit
+, pkg-config
+}:
+stdenv.mkDerivation rec {
+  pname = "aws-kms-pkcs11";
+  version = "0.0.11";
+
+  src = fetchFromGitHub {
+    owner = "JackOfMostTrades";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-diQl1UzrL4fRIY+eEwusScAgO2d7Pp1jsY4F//RyXik=";
+  };
+  patches = [ ./fix-up-includes.patch ];
+
+  buildInputs = [ aws-sdk-cpp json_c openssl p11-kit pkg-config ];
+  buildPhase = ''
+    g++ -g -shared -fPIC -Wall -o aws_kms_pkcs11.so \
+      attributes.cpp aws_kms_pkcs11.cpp certificates.cpp unsupported.cpp debug.cpp aws_kms_slot.cpp \
+      $(pkg-config --cflags --libs aws-cpp-sdk-core aws-cpp-sdk-kms aws-cpp-sdk-acm-pca json-c openssl p11-kit-1)
+  '';
+  installPhase = ''
+    install -Dm 0755 aws_kms_pkcs11.so $out/lib/pkcs11/aws_kms_pkcs11.so
+  '';
+
+  meta = with lib; {
+    description = "PKCS#11 provider using AWS KMS";
+    homepage = "https://github.com/JackOfMostTrades/aws-kms-pkcs11";
+    license = licenses.mit;
+    maintainers = with maintainers; [ iliana ];
+    platforms = platforms.all;
+  };
+}
