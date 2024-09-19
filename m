From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minivmac: init at 2024.06.08
Date: Thu, 19 Sep 2024 13:56:29 +0000
Message-ID: <343034.patch.d88ea29d11fb@nixpkgs.nixlore.dev>
In-Reply-To: <343034@nixpkgs.nixlore.dev>
References: <343034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343034/commits/d88ea29d11fbd49d2155446cd51afa245322ce34
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minivmac/package.nix | 53 ++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/mi/minivmac/package.nix

diff --git a/pkgs/by-name/mi/minivmac/package.nix b/pkgs/by-name/mi/minivmac/package.nix
new file mode 100644
index 000000000000..a143585f5280
--- /dev/null
+++ b/pkgs/by-name/mi/minivmac/package.nix
@@ -0,0 +1,53 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  buildPackages,
+  alsa-lib,
+  xorg,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "minivmac-erichelgeson";
+  version = "2024.06.08";
+
+  src = fetchFromGitHub {
+    owner = "erichelgeson";
+    repo = "minivmac";
+    rev = version;
+    hash = "sha256-iiEE0ioXh3keKUPfAB+YcE1iggGLpxT9N8LSVFDhttE=";
+  };
+
+  buildInputs = [ xorg.libX11 ];
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  configurePhase = ''
+    ${lib.getExe' buildPackages.stdenv.cc "cc"} setup/tool.c -o setup_t
+    ./setup_t -t lx64 > setup.sh
+
+    # Patch hardcoded references in setup.sh to cross-aware counterparts
+    substituteInPlace setup.sh --replace 'gcc ' '${stdenv.cc.targetPrefix}cc '
+    substituteInPlace setup.sh --replace 'strip --strip-unneeded' '${stdenv.cc.targetPrefix}strip --strip-unneeded'
+
+    sh < ./setup.sh
+  '';
+
+  installPhase = ''
+    install -Dm755 -t $out/bin ./minivmac
+  '';
+
+  # ensure libasound can be dlopen()'ed
+  postFixup = ''
+    patchelf --add-rpath "${lib.getLib alsa-lib}/lib" $out/bin/minivmac
+  '';
+
+  meta = with lib; {
+    description = "miniature early Macintosh emulator (fork from erichelgeson)";
+    homepage = "https://github.com/erichelgeson/minivmac";
+    license = licenses.gpl2;
+    maintainers = [ maintainers.flokli ];
+    platforms = platforms.linux;
+    sourceProvenance = [ sourceTypes.fromSource ];
+  };
+}
