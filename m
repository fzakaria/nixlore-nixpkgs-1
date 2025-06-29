From: "knoff" <selby@niko.ink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added colorscad package
Date: Sun, 29 Jun 2025 11:53:12 +0000
Message-ID: <420963.patch.2c542250e691@nixpkgs.nixlore.dev>
In-Reply-To: <420963@nixpkgs.nixlore.dev>
References: <420963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420963/commits/2c542250e69187a1a865afd9fd8d857a3ee5a16d
X-GitHub-Login: knoc-off
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colorscad/package.nix | 48 +++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/co/colorscad/package.nix

diff --git a/pkgs/by-name/co/colorscad/package.nix b/pkgs/by-name/co/colorscad/package.nix
new file mode 100644
index 000000000000..6cd0a222c06a
--- /dev/null
+++ b/pkgs/by-name/co/colorscad/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  lib3mf,
+  openscad,
+  openscad-package ? openscad,
+  makeWrapper,
+  zip,
+}:
+stdenv.mkDerivation rec {
+  pname = "colorscad";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "jschobben";
+    repo = "colorscad";
+    rev = "v${version}";
+    hash = "sha256-GnSSHmXws7d/uLCJMV17xfZ5Uzcfcmr8U4PHQEqJLdk=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    lib3mf
+  ];
+
+  postInstall = ''
+    # Runtime dependencies for the `colorscad` script.
+    wrapProgram $out/bin/colorscad \
+      --prefix PATH : "${lib.makeBinPath [openscad-package]}:$out/bin"
+  '';
+
+  meta = with lib; {
+    description = "Export OpenSCAD models to AMF or 3MF with preserved colors";
+    homepage = "https://github.com/jschobben/colorscad";
+    license = licenses.mit;
+    maintainers = with maintainers; ["knoc-off"];
+    platforms = platforms.all;
+    mainProgram = "colorscad";
+  };
+}
