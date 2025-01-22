From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] console-setup: init at 1.234
Date: Wed, 22 Jan 2025 20:50:57 +0000
Message-ID: <375929.patch.025dd66b8724@nixpkgs.nixlore.dev>
In-Reply-To: <375929@nixpkgs.nixlore.dev>
References: <375929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375929/commits/025dd66b8724b793f030ae101f7c7e49bec6d878
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/console-setup/package.nix | 56 +++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/co/console-setup/package.nix

diff --git a/pkgs/by-name/co/console-setup/package.nix b/pkgs/by-name/co/console-setup/package.nix
new file mode 100644
index 000000000000..cf5c554e54cc
--- /dev/null
+++ b/pkgs/by-name/co/console-setup/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitLab,
+  bdfresize,
+  perl,
+  unifont,
+  dejavu_fonts,
+  otf2bdf,
+  gitUpdater,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "console-setup";
+  version = "1.234";
+
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "installer-team";
+    repo = "console-setup";
+    tag = finalAttrs.version;
+    hash = "sha256-Sd2/bSBv7kb7CiPYGdK/3AkZQtIY0bCVSN7pGZzyvfM=";
+  };
+
+  buildInputs = [
+    bdfresize
+    otf2bdf
+    perl
+  ];
+
+  makeFlags = [ "prefix=${placeholder "out"}" ];
+
+  enableParallelBuilding = true;
+
+  postPatch = ''
+    patchShebangs .
+    substituteInPlace Fonts/Makefile --replace-fail '/usr/share/fonts/truetype/dejavu/' '${dejavu_fonts}/share/fonts/truetype/'
+    ln -s ${unifont}/share/fonts/unifont.bdf Fonts/bdf
+    substituteInPlace Fonts/Makefile --replace-fail 'rm -f $(fntdir)/bdf/unifont.bdf' ""
+  '';
+
+  preBuild = "make -j$NIX_BUILD_CORES bdf";
+
+  installTargets = [ "install-linux" ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Console font and keymap setup program";
+    homepage = "https://salsa.debian.org/installer-team/console-setup";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ ners ];
+    mainProgram = "setupcon";
+  };
+})
