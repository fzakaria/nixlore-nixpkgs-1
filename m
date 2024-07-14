From: "Alan Munoz" <afer.mg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add lz4json package
Date: Sun, 14 Jul 2024 04:23:25 +0000
Message-ID: <327009.patch.126435079083@nixpkgs.nixlore.dev>
In-Reply-To: <327009@nixpkgs.nixlore.dev>
References: <327009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327009/commits/126435079083607ca993919dd17e276e8841121d
X-GitHub-Login: afermg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lz/lz4json/package.nix | 36 +++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/lz/lz4json/package.nix

diff --git a/pkgs/by-name/lz/lz4json/package.nix b/pkgs/by-name/lz/lz4json/package.nix
new file mode 100644
index 000000000000..de10a46c78e8
--- /dev/null
+++ b/pkgs/by-name/lz/lz4json/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  lz4,
+  pkg-config,
+}:
+
+stdenv.mkDerivation {
+
+  pname = "lz4json";
+  version = "2-unstable-2019-12-29";
+  src = fetchFromGitHub {
+    owner = "andikleen";
+    repo = "lz4json";
+    rev = "c44c51005c505de2636cc1e59cde764490de7632";
+    sha256 = "sha256-rLjJ7qy7Tx0htW1VxrfCCqVbC6jNCr9H2vdDAfosxCA=";
+  };
+
+  buildInputs = [
+    lz4
+    pkg-config
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install -D lz4jsoncat $out/bin/lz4jsoncat
+  '';
+
+  meta = {
+    description = "LZ4 JSON compressor for Mozilla proprietary format";
+    homepage = "https://github.com/andikleen/lz4json";
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.afermg ];
+  };
+}
