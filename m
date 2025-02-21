From: "skal" <pascal.massimino@helsing.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] openeb: init at 5.1.0
Date: Fri, 21 Feb 2025 15:30:59 +0000
Message-ID: <383974.patch.c38acf44b662@nixpkgs.nixlore.dev>
In-Reply-To: <383974@nixpkgs.nixlore.dev>
References: <383974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383974/commits/c38acf44b662f5fb5755ab640c041d7051d968ff
X-GitHub-Login: skal-hs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openeb/package.nix | 59 ++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/op/openeb/package.nix

diff --git a/pkgs/by-name/op/openeb/package.nix b/pkgs/by-name/op/openeb/package.nix
new file mode 100644
index 000000000000..4bd969321034
--- /dev/null
+++ b/pkgs/by-name/op/openeb/package.nix
@@ -0,0 +1,59 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  protobuf,
+  makeWrapper,
+  opencv,
+  libusb,
+  boost,
+  libGL,
+  glew,
+  glfw3,
+}:
+
+stdenv.mkDerivation {
+  name = "openeb";
+
+  src = fetchFromGitHub {
+    owner = "prophesee-ai";
+    repo = "openeb";
+    rev = "b3160f0421b9ef08917a27cc2c24cc46705ddcb4";
+    sha256 = "sha256-BTCLkdtUG+ztxT6zJFjejB++Sn85R8QcKn2H39k3Qcs=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    protobuf
+    makeWrapper
+  ];
+
+  buildInputs = [
+    opencv
+    libusb
+    boost
+    libGL
+    glew
+    glfw3
+  ];
+
+  cmakeFlags = [ "-DCOMPILE_PYTHON3_BINDINGS=OFF" ];
+
+  postInstall = ''
+    for binary in $out/bin/metavision*; do
+      wrapProgram $binary \
+        --set LD_LIBRARY_PATH ${libGL}/lib
+    done
+  '';
+
+  meta = with lib; {
+    description = "Open source SDK to create applications leveraging event-based vision hardware equipment";
+    maintainers = with maintainers; [ gebner ];
+    platforms = platforms.unix;
+    license = licenses.asl20;
+    homepage = "https://www.prophesee.ai/metavision-sdk-pro/";
+  };
+}
