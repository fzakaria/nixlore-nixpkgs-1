From: "raspher" <raspher@posteo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asteroids3d: init at 1.0
Date: Sun, 28 Jan 2024 00:31:47 +0000
Message-ID: <284374.patch.f1257b383512@nixpkgs.nixlore.dev>
In-Reply-To: <284374@nixpkgs.nixlore.dev>
References: <284374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284374/commits/f1257b383512f25ce4fc60fcc625b7cf607d82ff
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asteroids3d/package.nix | 55 +++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/as/asteroids3d/package.nix

diff --git a/pkgs/by-name/as/asteroids3d/package.nix b/pkgs/by-name/as/asteroids3d/package.nix
new file mode 100644
index 000000000000..65cc7f9c31fa
--- /dev/null
+++ b/pkgs/by-name/as/asteroids3d/package.nix
@@ -0,0 +1,55 @@
+{ autoconf
+, automake
+, fetchgit
+, freeglut
+, lib
+, libGL
+, libGLU
+, makeBinaryWrapper
+, pkg-config
+, stdenv
+}:
+
+stdenv.mkDerivation rec {
+  pname = "asteroids3d";
+  version = "1.0";
+  src = fetchgit {
+    url = "https://codeberg.org/jengelh/asteroids3D.git";
+    rev = "v${version}";
+    hash = "sha256-Pwb6RXgXpp/nkh9sRY5hJLpJch2KITaq8wRFpr2Lzw4=";
+  };
+
+  buildInputs = [
+    freeglut
+    libGL
+    libGLU
+  ];
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    makeBinaryWrapper
+    pkg-config
+  ];
+
+  configurePhase = ''
+    runHook preConfigure
+
+    bash autogen.sh
+    ./configure --prefix=$out --with-gamesdir=$out/share/${pname}/ --with-gamedatadir=$out/share/${pname}/${pname}-data/
+
+    runHook postConfigure
+  '';
+
+  postInstall = ''
+    makeBinaryWrapper $out/share/${pname}/asteroids3D $out/bin/${pname}
+  '';
+
+  meta = with lib; {
+    homepage = "https://inai.de/projects/asteroids3D/";
+    description = "A first person game of blowing up asteroids";
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ raspher ];
+  };
+}
