From: "Manfred Gawlas" <manfredgawlas12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] pdftms: init at 1.0.0
Date: Fri, 14 Feb 2025 14:09:29 +0000
Message-ID: <382059.patch.bf8b2c34e0b1@nixpkgs.nixlore.dev>
In-Reply-To: <382059@nixpkgs.nixlore.dev>
References: <382059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382059/commits/bf8b2c34e0b1b5896debf4ac45b01f86cbdc001f
X-GitHub-Login: pingponghero12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdftms/package.nix | 50 ++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/pd/pdftms/package.nix

diff --git a/pkgs/by-name/pd/pdftms/package.nix b/pkgs/by-name/pd/pdftms/package.nix
new file mode 100644
index 000000000000..ac433d57e780
--- /dev/null
+++ b/pkgs/by-name/pd/pdftms/package.nix
@@ -0,0 +1,50 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  gnumake,
+  gcc,
+  yaml-cpp
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pdftms";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "pingponghero12";
+    repo = "pdftms";
+    rev = "main";
+    sha256 = "sha256-ig7L0/DOcTpKiODbWGfYMmLjlXgb4Am5sPQzf/Eo1hY=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    gnumake
+    gcc
+    yaml-cpp
+  ];
+
+  # Use -B -S to avoid error with normal mkdir -p build etc
+  configurePhase = ''
+    cmake -B build -S .
+  '';
+
+  buildPhase = ''
+    make -C build
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp build/pdftms $out/bin/
+  '';
+
+  meta = with lib; {
+    description = "PDF TUI Managment System";
+    homepage = "https://github.com/pingponghero12/pdftms";
+    license = licenses.mit;
+    maintainers = [ maintainers.pingponghero12 ];
+    platforms = platforms.linux;
+  };
+}
