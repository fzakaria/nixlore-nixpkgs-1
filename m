From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frink-tcl: init at 2.2.2p4
Date: Sat, 22 Feb 2025 11:41:04 +0000
Message-ID: <384219.patch.8c9375c680d7@nixpkgs.nixlore.dev>
In-Reply-To: <384219@nixpkgs.nixlore.dev>
References: <384219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384219/commits/8c9375c680d70f83c9901f69c0a300a3612be51b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frink-tcl/package.nix | 31 +++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/fr/frink-tcl/package.nix

diff --git a/pkgs/by-name/fr/frink-tcl/package.nix b/pkgs/by-name/fr/frink-tcl/package.nix
new file mode 100644
index 000000000000..add679215822
--- /dev/null
+++ b/pkgs/by-name/fr/frink-tcl/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "frink";
+  version = "2.2.2p4";
+
+  src = fetchurl {
+    url = "http://catless.ncl.ac.uk/pub/frink-${finalAttrs.version}.tar.gz";
+    hash = "sha256-bMqknY/045yN5EZWL9sr3x7BcMABylfidV35qohtc00=";
+  };
+
+  postPatch = ''
+    substituteInPlace configure --replace '-ansii' '-ansi'
+  '';
+
+  preInstall = ''
+    mkdir -p $out/bin
+  '';
+
+  meta = {
+    description = "Tcl source code formatter";
+    homepage = "https://catless.ncl.ac.uk/Programs/Frink/";
+    platforms = lib.platforms.unix;
+    mainProgram = "frink";
+    maintainers = with lib.maintainers; [ ehmry ];
+  };
+})
