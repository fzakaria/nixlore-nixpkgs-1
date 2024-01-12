From: "Nojus Dulskis" <contact@nojus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edcas-client: init at 0.2.6
Date: Fri, 12 Jan 2024 14:16:48 +0000
Message-ID: <280509.patch.78b7239275d8@nixpkgs.nixlore.dev>
In-Reply-To: <280509@nixpkgs.nixlore.dev>
References: <280509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280509/commits/78b7239275d88a26f4b05e03b4e8723c990b7aec
X-GitHub-Login: pabloaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edcas-client/package.nix | 83 ++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/ed/edcas-client/package.nix

diff --git a/pkgs/by-name/ed/edcas-client/package.nix b/pkgs/by-name/ed/edcas-client/package.nix
new file mode 100644
index 000000000000..92676372f56d
--- /dev/null
+++ b/pkgs/by-name/ed/edcas-client/package.nix
@@ -0,0 +1,83 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, rustPlatform
+, pkg-config
+, openssl
+, cmake
+, wayland
+, libX11, libXcursor, libXi, libXrandr
+, libxkbcommon, libxcb
+, libglvnd 
+}:
+
+let
+  rpathLibs = [
+    libglvnd
+    libXcursor
+    libXi
+    libxkbcommon
+    libXrandr
+    libX11
+    wayland
+  ];
+in rustPlatform.buildRustPackage rec {
+  pname = "edcas-client";
+  version = "0.2.6";
+
+  src = fetchFromGitHub {
+    owner = "arne-fuchs";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-1IkaulUeTdAbLSaVmINaAMrfAK5SSGFpW2l04PPZylA=";
+  };
+
+  cargoDeps = rustPlatform.importCargoLock {
+    lockFile = ./Cargo.lock;
+  };
+  
+  cargoSha256 = "sha256-zYgNPlKCQ3g5p9W2jdcX/O21tCmklJh3om1oEOfo0QE=";
+
+  buildInputs = [
+    libxcb
+    libX11
+    libxkbcommon
+    openssl
+  ];
+  
+  nativeBuildInputs = [ 
+    pkg-config 
+    cmake 
+    rustPlatform.bindgenHook 
+  ];
+
+  postPatch = ''
+    substituteInPlace ./src/app/materials.rs --replace '/usr/share/edcas-client/' "$out/usr/share/"
+    substituteInPlace ./src/app/settings.rs --replace '/etc/edcas-client/' "$out/etc/"
+    substituteInPlace ./src/app/about.rs --replace '/usr/share/edcas-client/' "$out/"
+    substituteInPlace ./src/app/news.rs --replace '/usr/share/edcas-client/' "$out/"
+    substituteInPlace ./src/main.rs --replace '/usr/share/edcas-client/' "$out/"
+  '';
+
+  postFixup = ''
+    patchelf --set-rpath "${lib.makeLibraryPath rpathLibs}:$(patchelf --print-rpath $out/bin/edcas-client)" $out/bin/edcas-client
+  '';
+
+  postInstall = ''
+    mkdir -p $out/etc/ $out/usr/share $out/graphics/logo
+    
+    install -Dm644 $src/graphics/logo/edcas_128.png $src/graphics/logo/edcas.png "$out/graphics/logo"
+    install -Dm644 $src/settings-example.json "$out/etc/settings-example.json"
+    install -Dm644 $src/materials.json "$out/usr/share/materials.json"
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/arne-fuchs/edcas-client/";
+    description = "Compact information dashboard for Elite Dangerous game";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    mainProgram = "edcas-client";
+    maintainers = with maintainers; [ pabloaul ];
+  };
+
+}
