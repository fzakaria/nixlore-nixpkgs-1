From: "Jakub Mendyk" <jakub@ndyk.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rtlamr: init at 0.9.3-unstable-2023-08-13
Date: Mon, 09 Sep 2024 18:18:34 +0000
Message-ID: <340833.patch.e49b60f62705@nixpkgs.nixlore.dev>
In-Reply-To: <340833@nixpkgs.nixlore.dev>
References: <340833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340833/commits/e49b60f62705344a1269d03ba6386b5716f9947f
X-GitHub-Login: JMendyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtlamr/package.nix | 31 ++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/rt/rtlamr/package.nix

diff --git a/pkgs/by-name/rt/rtlamr/package.nix b/pkgs/by-name/rt/rtlamr/package.nix
new file mode 100644
index 000000000000..95e8bc9497ee
--- /dev/null
+++ b/pkgs/by-name/rt/rtlamr/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+buildGoModule rec {
+  pname = "rtlamr";
+  version = "0.9.3-unstable-2023-08-13";
+
+  src = fetchFromGitHub {
+    owner = "bemasher";
+    repo = "rtlamr";
+    rev = "dcdddc5a6e7717a038e9346d0adcf9669e4f60b7";
+    sha256 = "sha256-r3dMCpNBCQsqSlFYYfOtVMMgPOagWks6PPWOn5PsLZs";
+  };
+
+  vendorHash = "sha256-uT6zfsWgIot0EMNqwtwJNFXN/WaAyOGfcYJjuyOXT4g=";
+
+  meta = {
+    description = "Rtl-sdr receiver for Itron ERT compatible smart meters";
+    longDescription = ''
+      An rtl-sdr receiver for Itron ERT compatible smart meters operating
+      in the 900MHz ISM band
+    '';
+    homepage = "https://github.com/bemasher/rtlamr";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ jmendyk ];
+    platforms = lib.platforms.unix;
+  };
+}
