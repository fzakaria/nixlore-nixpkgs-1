From: "rczb" <rc-zb@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c-intro-and-ref: init at 0.0-unstable-2024-08-31
Date: Sat, 19 Oct 2024 12:56:48 +0000
Message-ID: <349765.patch.4a78c0e98245@nixpkgs.nixlore.dev>
In-Reply-To: <349765@nixpkgs.nixlore.dev>
References: <349765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349765/commits/4a78c0e982452b6d7dc3fb821f035df5191120e6
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Lin Jian <me@linj.tech>
---
 pkgs/by-name/c-/c-intro-and-ref/package.nix | 71 +++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/c-/c-intro-and-ref/package.nix

diff --git a/pkgs/by-name/c-/c-intro-and-ref/package.nix b/pkgs/by-name/c-/c-intro-and-ref/package.nix
new file mode 100644
index 000000000000..b1b212e1c765
--- /dev/null
+++ b/pkgs/by-name/c-/c-intro-and-ref/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromSavannah,
+  texinfo,
+  texliveBasic,
+  ghostscript,
+  unstableGitUpdater,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "c-intro-and-ref";
+  version = "0.0-unstable-2024-08-31";
+
+  src = fetchFromSavannah {
+    repo = "c-intro-and-ref";
+    rev = "62962013107481127176ef04d69826e41f51313c";
+    hash = "sha256-Fmli3x8zvPntvCvV/wbEkxWzW9uDMZgCElPkKo9TS6Y=";
+  };
+
+  nativeBuildInputs = [
+    texinfo
+    ghostscript
+    texliveBasic
+  ];
+
+  buildFlags = [
+    "c.info"
+    "c.dvi"
+    "c.pdf"
+    # FIXME: Not a HASH reference at (texinfo)/share/texinfo/Texinfo/Convert/DocBook.pm
+    # "c.doc"
+    "c.html"
+    "c.html.d"
+    "c.txt"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    dst_info=$out/share/info
+    dst_doc=$out/share/doc/c-intro-and-ref
+    mkdir -p $dst_info
+    mkdir -p $dst_doc
+
+    cp -prv -t $dst_info \
+        c.info c.info-*
+    cp -prv -t $dst_doc \
+        c.dvi \
+        c.pdf \
+        c.html \
+        c.html.d \
+        c.txt
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "GNU C Language Intro and Reference Manual";
+    longDescription = ''
+      This manual explains the C language for use with the GNU Compiler
+      Collection (GCC) on the GNU/Linux operating system and other systems. We
+      refer to this dialect as GNU C. If you already know C, you can use this as
+      a reference manual.
+    '';
+    homepage = "https://www.gnu.org/software/c-intro-and-ref/";
+    changelog = "https://git.savannah.nongnu.org/cgit/c-intro-and-ref.git/plain/ChangeLog?id=${finalAttrs.src.rev}";
+    license = lib.licenses.fdl13Plus;
+    maintainers = with lib.maintainers; [ rc-zb ];
+    platforms = lib.platforms.all;
+  };
+})
