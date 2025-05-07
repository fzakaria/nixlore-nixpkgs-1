From: "cyclesw" <1939653182@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] brpc: init at 1.12.1
Date: Wed, 07 May 2025 03:35:13 +0000
Message-ID: <404826.patch.f6c7b23fcf98@nixpkgs.nixlore.dev>
In-Reply-To: <404826@nixpkgs.nixlore.dev>
References: <404826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404826/commits/f6c7b23fcf98ef0fa7275932901c6f3b74f399a8
X-GitHub-Login: cyclesw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brpc/package.nix | 52 ++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/br/brpc/package.nix

diff --git a/pkgs/by-name/br/brpc/package.nix b/pkgs/by-name/br/brpc/package.nix
new file mode 100644
index 000000000000..aca7bd771031
--- /dev/null
+++ b/pkgs/by-name/br/brpc/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gtest,
+  gperftools,
+  gflags,
+  openssl,
+  zlib,
+  protobuf,
+  leveldb,
+}:
+
+stdenv.mkDerivation rec{
+  pname = "brpc";
+  version = "1.12.1";
+
+  src = fetchFromGitHub ({
+    owner = "apache";
+    repo = "brpc";
+    rev = version;
+    sha256 = "sha256-BKT3oaFR3fAet96w1b+fAsS48M5DcmPdFdYeTWMZPLY=";
+  });
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ gtest ];
+  propagatedBuildInputs = [ openssl zlib leveldb protobuf gflags gperftools ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "DOWNLOAD_GTEST" false)
+  ];
+
+  doCheck = true;
+
+  patches = [
+  ];
+
+  preFixup = ''
+      substituteInPlace "$out/lib/pkgconfig/brpc.pc" \
+        --replace 'includedir=''${prefix}//' 'includedir=/' \
+        --replace 'libdir=''${prefix}//' 'libdir=/'
+  '';
+
+
+  meta = with lib; {
+    description = "an Industrial-grade RPC framework using C++ Language";
+    homepacge   = "https://github.com/apache/brpc";
+    license     = licenses.asl20;
+    platforms   = platforms.all;
+  };
+}
\ No newline at end of file
