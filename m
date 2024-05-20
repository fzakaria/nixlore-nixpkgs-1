From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liblapin: init at 0-unstable-2024-05-20
Date: Mon, 20 May 2024 07:41:37 +0000
Message-ID: <313069.patch.ddd0c8f0e140@nixpkgs.nixlore.dev>
In-Reply-To: <313069@nixpkgs.nixlore.dev>
References: <313069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313069/commits/ddd0c8f0e140af21a779ffb818e2657f1aae34c0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblapin/package.nix | 59 ++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/li/liblapin/package.nix

diff --git a/pkgs/by-name/li/liblapin/package.nix b/pkgs/by-name/li/liblapin/package.nix
new file mode 100644
index 000000000000..97bcb1d1e181
--- /dev/null
+++ b/pkgs/by-name/li/liblapin/package.nix
@@ -0,0 +1,59 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  sfml,
+  libffcall,
+  libusb-compat-0_1,
+  libudev-zero,
+}:
+
+stdenv.mkDerivation {
+  name = "liblapin";
+  version = "0-unstable-2024-05-20";
+
+  src = fetchFromGitHub {
+    owner = "Damdoshi";
+    repo = "LibLapin";
+    rev = "27955d24f3efd10fe4f556a4f292d731813d3de3";
+    hash = "sha256-h8LuhTgFOFnyDeFeoEanD64/nmDyLeh6R9tw9X6GP8g=";
+  };
+
+  prePatch = ''
+    # camera module fails to build with opencv, due to missing V4L2 support
+    rm -rf src/camera
+
+    substituteInPlace Makefile \
+      --replace-fail "/bin/echo" "echo"
+  '';
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 liblapin.a $out/lib/liblapin.a
+
+    rm -rf include/private
+    cp -r include $out
+
+    runHook postInstall
+  '';
+
+  buildInputs = [
+    sfml
+    libffcall
+    libusb-compat-0_1
+    libudev-zero
+  ];
+
+  outputs = [ "out" "dev" ];
+
+  meta = {
+    description = "Multimedia library for rookies and prototyping";
+    homepage = "https://liblapin.org?lan=en";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
