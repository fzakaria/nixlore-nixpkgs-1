From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] pigpio: init at 79
Date: Wed, 30 Oct 2024 07:56:15 +0000
Message-ID: <352308.patch.22162d223e0e@nixpkgs.nixlore.dev>
In-Reply-To: <352308@nixpkgs.nixlore.dev>
References: <352308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352308/commits/22162d223e0e9946cb9e59a19d403745bc2081fa
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pigpio/package.nix | 35 ++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/pi/pigpio/package.nix

diff --git a/pkgs/by-name/pi/pigpio/package.nix b/pkgs/by-name/pi/pigpio/package.nix
new file mode 100644
index 000000000000..ddde61ca0b7b
--- /dev/null
+++ b/pkgs/by-name/pi/pigpio/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  buildPythonPackage ? null,
+}:
+
+let
+  mkDerivation =
+    if builtins.isNull buildPythonPackage then stdenv.mkDerivation else buildPythonPackage;
+in
+mkDerivation rec {
+  pname = "pigpio";
+  version = "79";
+
+  src = fetchFromGitHub {
+    owner = "joan2937";
+    repo = "pigpio";
+    tag = "v${version}";
+    hash = "sha256-Z+SwUlBbtWtnbjTe0IghR3gIKS43ZziN0amYtmXy7HE=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    description = "C library for the Raspberry which allows control of the General Purpose Input Outputs (GPIO)";
+    homepage = "https://github.com/joan2937/pigpio";
+    license = with lib.licenses; [ unlicense ];
+    maintainers = with lib.maintainers; [ doronbehar ];
+    platforms = lib.platforms.linux;
+  };
+}
