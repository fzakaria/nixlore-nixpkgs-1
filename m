From: "Luna Simons" <luna@bddvlpr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtl-sdr-blog: init at 1.3.4
Date: Tue, 23 Jan 2024 18:14:33 +0000
Message-ID: <283280.patch.88bca383112d@nixpkgs.nixlore.dev>
In-Reply-To: <283280@nixpkgs.nixlore.dev>
References: <283280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283280/commits/88bca383112d1a9b4fabe5cffebee0d37c9a9394
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtl-sdr-blog/package.nix | 41 ++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/rt/rtl-sdr-blog/package.nix

diff --git a/pkgs/by-name/rt/rtl-sdr-blog/package.nix b/pkgs/by-name/rt/rtl-sdr-blog/package.nix
new file mode 100644
index 000000000000..82d49458f962
--- /dev/null
+++ b/pkgs/by-name/rt/rtl-sdr-blog/package.nix
@@ -0,0 +1,41 @@
+{ stdenv
+, fetchFromGitHub
+, pkg-config
+, cmake
+, libusb1
+, lib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "rtl-sdr-blog";
+  version = "1.3.4";
+
+  src = fetchFromGitHub {
+    owner = "rtlsdrblog";
+    repo = pname;
+    rev = "V${version}";
+    hash = "sha256-4Qeawd8V68j9Gfw+AgLXHhiiTpyJM1/eb16AZCTa0Vc=";
+  };
+
+  nativeBuildInputs = [ pkg-config cmake ];
+  propagatedBuildInputs = [ libusb1 ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace '/etc/udev/rules.d' "$out/etc/udev/rules.d" \
+      --replace "VERSION_INFO_PATCH_VERSION git" "VERSION_INFO_PATCH_VERSION ${lib.versions.patch version}"
+  '';
+
+  cmakeFlags = lib.optionals stdenv.isLinux [
+    "-DINSTALL_UDEV_RULES=ON"
+    "-DWITH_RPC=ON"
+  ];
+
+  meta = with lib; {
+    description = "Modified Osmocom drivers with enhancements for RTL-SDR Blog V3 and V4 units";
+    homepage = "https://github.com/rtlsdrblog/rtl-sdr-blog";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ bddvlpr ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
