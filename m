From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rsdkv4: init at 1.3.2
Date: Sun, 28 Apr 2024 03:18:30 +0000
Message-ID: <307384.patch.01987abb3c29@nixpkgs.nixlore.dev>
In-Reply-To: <307384@nixpkgs.nixlore.dev>
References: <307384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307384/commits/01987abb3c296cac0d0de9af8c3ab57fd414ee46
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsdkv4/package.nix | 45 ++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/rs/rsdkv4/package.nix

diff --git a/pkgs/by-name/rs/rsdkv4/package.nix b/pkgs/by-name/rs/rsdkv4/package.nix
new file mode 100644
index 000000000000..91cfed83d9ab
--- /dev/null
+++ b/pkgs/by-name/rs/rsdkv4/package.nix
@@ -0,0 +1,45 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, pkg-config
+, glew
+, SDL2
+, libvorbis
+, libXcursor
+, libXrandr
+, libXext
+, libXScrnSaver
+, libXi
+, libXfixes
+}:
+
+stdenv.mkDerivation rec {
+  pname = "RSDKv4";
+  version = "1.3.2";
+
+  src = fetchFromGitHub {
+    owner = "Rubberduckycooly";
+    repo = "Sonic-1-2-2013-Decompilation";
+    rev = version;
+    fetchSubmodules = true;
+    sha256 = "sha256-hTBhSfauu0ccEtu/chyIr7EAXjlgYiZpeU66AkgreUo=";
+  };
+
+  postPatch = ''
+    substituteInPlace RSDKv4/RetroEngine.hpp \
+      --replace-fail '#include <SDL.h>' '#include <SDL2/SDL.h>'
+  '';
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ glew SDL2 libvorbis libXcursor libXext libXScrnSaver libXrandr libXi libXfixes ];
+
+  installFlags = [ "prefix=$(out)" ];
+
+  meta = {
+    description = "Decompilation of Sonic 1 & Sonic 2";
+    homepage = "https://github.com/Rubberduckycooly/Sonic-1-2-2013-Decompilation";
+    license = lib.licenses.unfreeRedistributable;
+    maintainers = [ lib.maintainers.puffnfresh ];
+    platforms = lib.platforms.linux;
+  };
+}
