From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rsdkv5: init at 8278952
Date: Wed, 01 May 2024 07:06:33 +0000
Message-ID: <308191.patch.56ff85fa6e13@nixpkgs.nixlore.dev>
In-Reply-To: <308191@nixpkgs.nixlore.dev>
References: <308191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308191/commits/56ff85fa6e136613fe2ac6d692247b525e56e10f
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsdkv5/package.nix | 61 ++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/rs/rsdkv5/package.nix

diff --git a/pkgs/by-name/rs/rsdkv5/package.nix b/pkgs/by-name/rs/rsdkv5/package.nix
new file mode 100644
index 000000000000..7de35e1f7889
--- /dev/null
+++ b/pkgs/by-name/rs/rsdkv5/package.nix
@@ -0,0 +1,61 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, pkg-config
+, glew
+, glfw
+, libtheora
+, portaudio
+, libogg
+, zlib
+, SDL2
+, libXcursor
+, libXrandr
+, libXext
+, libXScrnSaver
+, libXi
+, libXfixes
+}:
+
+stdenv.mkDerivation rec {
+  pname = "RSDKv5";
+  version = lib.strings.substring 0 7 src.rev;
+
+  src = fetchFromGitHub {
+    owner = "Rubberduckycooly";
+    repo = "Sonic-Mania-Decompilation";
+    rev = "8278952deec0e5acbe3a0d5bd3a7bac4c297e65a";
+    fetchSubmodules = true;
+    sha256 = "sha256-q8aQxgu3ssqqNtNLKL4DbbsuddeXk5HoY+G79ep5/Sk=";
+  };
+
+  sourceRoot = "${src.name}/dependencies/RSDKv5";
+
+  postPatch = ''
+    substituteInPlace makefiles/Linux.cfg \
+      --replace-fail 'portaudio' 'portaudio-2.0'
+  '';
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ glew glfw libtheora portaudio libogg zlib SDL2 libXcursor libXext libXScrnSaver libXrandr libXi libXfixes ];
+
+  makeFlags = [ "AUTOBUILD=1" ];
+
+  installPhase = ''
+    mkdir -p $out/share $out/bin
+    cp -r bin/Linux/OGL $out/share/rsdkv5
+    ln -s $out/share/rsdkv5/RSDKv5U $out/bin/
+  '';
+
+  postFixup = ''
+    patchelf --add-rpath $out/share/rsdkv5 $out/share/rsdkv5/RSDKv5U
+  '';
+
+  meta = {
+    description = "Decompilation of Sonic Mania";
+    homepage = "https://github.com/Rubberduckycooly/Sonic-Mania-Decompilation";
+    license = lib.licenses.unfreeRedistributable;
+    maintainers = [ lib.maintainers.puffnfresh ];
+    platforms = lib.platforms.linux;
+  };
+}
