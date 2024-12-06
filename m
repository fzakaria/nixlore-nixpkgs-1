From: "Cryo" <cryo@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chsrc: init at 0.1.9
Date: Fri, 06 Dec 2024 11:02:08 +0000
Message-ID: <362373.patch.ff1502b97d89@nixpkgs.nixlore.dev>
In-Reply-To: <362373@nixpkgs.nixlore.dev>
References: <362373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362373/commits/ff1502b97d8902e4b4f0bd21b8ba024fbcbec9d0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ch/chsrc/disable-static-compiling.patch   | 14 ++++++
 pkgs/by-name/ch/chsrc/package.nix             | 46 +++++++++++++++++++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/ch/chsrc/disable-static-compiling.patch
 create mode 100644 pkgs/by-name/ch/chsrc/package.nix

diff --git a/pkgs/by-name/ch/chsrc/disable-static-compiling.patch b/pkgs/by-name/ch/chsrc/disable-static-compiling.patch
new file mode 100644
index 000000000000..470deb32e9c9
--- /dev/null
+++ b/pkgs/by-name/ch/chsrc/disable-static-compiling.patch
@@ -0,0 +1,14 @@
+diff --git a/Makefile b/Makefile
+index 99065da..2415738 100644
+--- a/Makefile
++++ b/Makefile
+@@ -16,9 +16,6 @@ endif
+ ifeq ($(CC), clang)
+ 	CFLAGS += $(CLANG_FLAGS)
+ endif
+-ifeq ($(shell uname), Linux)
+-	CFLAGS += -static
+-endif
+ 
+ Target = chsrc
+ 
diff --git a/pkgs/by-name/ch/chsrc/package.nix b/pkgs/by-name/ch/chsrc/package.nix
new file mode 100644
index 000000000000..d59c2823ee20
--- /dev/null
+++ b/pkgs/by-name/ch/chsrc/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  texinfo,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "chsrc";
+  version = "0.1.9";
+
+  src = fetchFromGitHub {
+    owner = "RubyMetric";
+    repo = finalAttrs.pname;
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-MwT6SuDisJ2ynxlOqAUA8WjhrTeUcyoAMArehnby8Yw=";
+  };
+
+  nativeBuildInputs = [ texinfo ];
+
+  patches = [
+    ./disable-static-compiling.patch
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 chsrc $out/bin/chsrc
+    install -Dm644 doc/chsrc.1 -t $out/share/man/man1/
+    makeinfo doc/chsrc.texi --output=chsrc.info
+    install -Dm 644 chsrc.info -t $out/share/info/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Change Source everywhere for every software";
+    homepage = "https://chsrc.run/";
+    changelog = "https://github.com/RubyMetric/chsrc/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      gpl3Plus
+      mit
+    ];
+    maintainers = with lib.maintainers; [ cryo ];
+    platforms = lib.platforms.all;
+    mainProgram = "chsrc";
+  };
+})
