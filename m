From: "Jan Christoph Ebersbach" <jan-christoph.ebersbach@identinet.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yeahconsole: init at 0.1.3
Date: Sat, 10 Aug 2024 18:33:13 +0000
Message-ID: <333748.patch.731de59cb598@nixpkgs.nixlore.dev>
In-Reply-To: <333748@nixpkgs.nixlore.dev>
References: <333748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333748/commits/731de59cb598d1cea814b84210622cc5e72da092
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ye/yeahconsole/package.nix | 36 +++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ye/yeahconsole/package.nix

diff --git a/pkgs/by-name/ye/yeahconsole/package.nix b/pkgs/by-name/ye/yeahconsole/package.nix
new file mode 100644
index 000000000000..9cf2ec38ecc3
--- /dev/null
+++ b/pkgs/by-name/ye/yeahconsole/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libX11,
+  libXrandr,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "yeahconsole";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "jceb";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-Ea6erNF9hEhDHlWLctu1SHFVoXXXsPeWUbvCBSZwn4s=";
+  };
+
+  buildInputs = [
+    libX11
+    libXrandr
+  ];
+
+  preConfigure = ''
+    sed -i "s@PREFIX = /usr/local@PREFIX = $out@g" Makefile
+  '';
+
+  meta = {
+    description = "Turns an xterm into a gamelike console";
+    homepage = "https://github.com/jceb/yeahconsole";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ jceb ];
+    platforms = lib.platforms.all;
+  };
+}
