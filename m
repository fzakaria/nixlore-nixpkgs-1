From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] pigpio: init at 79
Date: Mon, 03 Jun 2024 15:00:37 +0000
Message-ID: <316936.patch.7a9a2f932bcc@nixpkgs.nixlore.dev>
In-Reply-To: <316936@nixpkgs.nixlore.dev>
References: <316936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316936/commits/7a9a2f932bcc330cd4abcbe2505959585243c458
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
index 000000000000..c2a1fa26adc6
--- /dev/null
+++ b/pkgs/by-name/pi/pigpio/package.nix
@@ -0,0 +1,35 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, buildPythonPackage ? null
+}:
+
+let
+  mkDerivation = if builtins.isNull buildPythonPackage then
+    stdenv.mkDerivation
+  else
+    buildPythonPackage
+  ;
+in mkDerivation rec {
+  pname = "pigpio";
+  version = "79";
+
+  src = fetchFromGitHub {
+    owner = "joan2937";
+    repo = "pigpio";
+    rev = "v${version}";
+    hash = "sha256-Z+SwUlBbtWtnbjTe0IghR3gIKS43ZziN0amYtmXy7HE=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = with lib; {
+    description = "Pigpio is a C library for the Raspberry which allows control of the General Purpose Input Outputs (GPIO";
+    homepage = "https://github.com/joan2937/pigpio";
+    license = with licenses; [ unlicense ];
+    maintainers = with maintainers; [ doronbehar ];
+  };
+}
