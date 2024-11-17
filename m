From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minutor: init at 2.21.0
Date: Sun, 17 Nov 2024 12:15:31 +0000
Message-ID: <356699.patch.be835b400897@nixpkgs.nixlore.dev>
In-Reply-To: <356699@nixpkgs.nixlore.dev>
References: <356699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356699/commits/be835b4008978bdc014977373e42de96ae32eabb
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minutor/package.nix | 43 +++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/mi/minutor/package.nix

diff --git a/pkgs/by-name/mi/minutor/package.nix b/pkgs/by-name/mi/minutor/package.nix
new file mode 100644
index 000000000000..1bf92d38431f
--- /dev/null
+++ b/pkgs/by-name/mi/minutor/package.nix
@@ -0,0 +1,43 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  qt5,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "minutor";
+  version = "2.21.0";
+
+  src = fetchFromGitHub {
+    owner = "mrkite";
+    repo = finalAttrs.pname;
+    rev = "refs/tags/${finalAttrs.version}";
+    sha256 = "0ldjnrk429ywf8cxdpjkam5k73s6fq7lvksandfn3xn7gl9np5rk";
+  };
+
+  preConfigure = ''
+    substituteInPlace minutor.pro \
+      --replace-fail /usr "$out"
+  '';
+
+  nativeBuildInputs = [
+    qt5.qmake
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt5.qtbase
+    zlib
+  ];
+
+  meta = {
+    description = "Easy to use mapping tool for Minecraft";
+    maintainers = [ lib.maintainers.sternenseemann ];
+    license = lib.licenses.bsd2;
+    homepage = "https://seancode.com/minutor/";
+    inherit (qt5.qtbase.meta) platforms;
+    mainProgram = "minutor";
+  };
+})
