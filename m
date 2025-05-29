From: "Zachary Weiss" <20050953+zacharyweiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deark: init at 1.7.0
Date: Thu, 29 May 2025 17:13:55 +0000
Message-ID: <412132.patch.66c7ea582baa@nixpkgs.nixlore.dev>
In-Reply-To: <412132@nixpkgs.nixlore.dev>
References: <412132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412132/commits/66c7ea582baa2b7728ad3e5e567fd19b827067ef
X-GitHub-Login: zacharyweiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deark/package.nix | 72 +++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/de/deark/package.nix

diff --git a/pkgs/by-name/de/deark/package.nix b/pkgs/by-name/de/deark/package.nix
new file mode 100644
index 000000000000..4660cac2e313
--- /dev/null
+++ b/pkgs/by-name/de/deark/package.nix
@@ -0,0 +1,72 @@
+{
+  fetchFromGitHub,
+  stdenv,
+  lib,
+  help2man,
+  installShellFiles,
+}:
+stdenv.mkDerivation rec {
+  pname = "deark";
+  version = "1.7.0";
+
+  src = fetchFromGitHub {
+    owner = "jsummers";
+    repo = "deark";
+    tag = "v${version}";
+    hash = "sha256-dyX41gWZnZ/07Vyxo1x4Y8neGHS5ev+YyBJ0cUH+gKY=";
+  };
+
+  nativeBuildInputs = [
+    help2man
+    installShellFiles
+  ];
+  postBuild = ''
+    make man
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 deark $out/bin/deark
+    installManPage deark.1
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Utility for file format and metadata analysis, data extraction, decompression, and image format decoding";
+    longDescription = ''
+      Deark is a portable command-line utility that can decode certain
+      types of files, and either convert them to a more-modern or
+      more-readable format, or extract embedded files from them.
+    '';
+    homepage = "https://entropymine.com/deark/";
+    downloadPage = "https://github.com/jsummers/deark/";
+    # cf. READMEs under "foreign" folder for details
+    license = with lib.licenses; [
+      mit
+      # deark itself + modifications to foreign code, sans foreign code
+      # ozunreduce.h (dual-licensed: MIT is one option)
+      free
+      # miniz*.h (MIT-style, predates standardized licenses)
+      # ozunreduce.h (dual-licensed: public domain is one option)
+      # dskdcmps.h (public domain)
+      # uncompface.h ("Permission is given to distribute these sources, as long as the
+      #                copyright messages are not removed, and no monies are exchanged"
+      #                + waiver of liability)
+      unfreeRedistributable
+      # lzhuf.* (no copywrite notice, predates standardized licenses,
+      #          widely distributed & intent appears to be free use)
+      # "By necessity, Deark contains knowledge about how to decode various
+      # third-party file formats. This knowledge includes data structures,
+      # algorithms, tables, color palettes, etc. The author(s) of Deark
+      # make no intellectual property claims to this essential knowledge,
+      # but they cannot guarantee that no one else will attempt to do so.
+      # Deark contains VGA and CGA bitmapped fonts, which have no known
+      # copyright claims."
+    ];
+    maintainers = with lib.maintainers; [ zacharyweiss ];
+    mainProgram = "deark";
+    platforms = lib.platforms.unix;
+  };
+}
