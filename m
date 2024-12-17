From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pigpio: init at 79
Date: Tue, 17 Dec 2024 21:37:26 +0000
Message-ID: <366003.patch.bcbe34f62862@nixpkgs.nixlore.dev>
In-Reply-To: <366003@nixpkgs.nixlore.dev>
References: <366003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366003/commits/bcbe34f628626af87eb7dd580478e1b24da78811
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pigpio/package.nix | 35 ++++++++++++++++++++++++++++++
 pkgs/top-level/python-packages.nix |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/pi/pigpio/package.nix

diff --git a/pkgs/by-name/pi/pigpio/package.nix b/pkgs/by-name/pi/pigpio/package.nix
new file mode 100644
index 000000000000..8b444926c94c
--- /dev/null
+++ b/pkgs/by-name/pi/pigpio/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  python3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pigpio";
+  version = "79";
+
+  src = fetchFromGitHub {
+    owner = "joan2937";
+    repo = "pigpio";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Z+SwUlBbtWtnbjTe0IghR3gIKS43ZziN0amYtmXy7HE=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  postInstall = ''
+    install -Dm444 "$cmakeDir"/pigpio.py "$out/${python3.sitePackages}"/pigpio.py
+  '';
+
+  meta = with lib; {
+    description = "C library for the Raspberry Pi which allows control of the General Purpose Input Outputs (GPIO)";
+    license = licenses.unlicense;
+    homepage = "http://abyz.me.uk/rpi/pigpio/index.html";
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ veprbl ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7066958e5e22..83caba00b8ad 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10145,6 +10145,8 @@ self: super: with self; {
 
   pfzy = callPackage ../development/python-modules/pfzy { };
 
+  pigpio = toPythonModule (pkgs.pigpio.override { python3 = python; });
+
   ping3 = callPackage ../development/python-modules/ping3 { };
 
   pins = callPackage ../development/python-modules/pins { };
