From: "Ezri Zhu" <me@ezrizhu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libident: init at 0.22
Date: Sun, 18 May 2025 09:57:03 +0000
Message-ID: <408311.patch.b5c1513e43c9@nixpkgs.nixlore.dev>
In-Reply-To: <408311@nixpkgs.nixlore.dev>
References: <408311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408311/commits/b5c1513e43c9a8e418475c8b26ef313ac4b839e5
X-GitHub-Login: ezrizhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libident/package.nix | 33 ++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/li/libident/package.nix

diff --git a/pkgs/by-name/li/libident/package.nix b/pkgs/by-name/li/libident/package.nix
new file mode 100644
index 000000000000..b3ccdfa9908b
--- /dev/null
+++ b/pkgs/by-name/li/libident/package.nix
@@ -0,0 +1,33 @@
+{
+  stdenv,
+  lib,
+  fetchzip,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libident";
+  version = "0.22";
+  src = fetchzip {
+    url = "https://ftp.lysator.liu.se/pub/ident/libs/${pname}-${version}.tar.gz";
+    hash = "sha256-kMh5Ch8r6k76wFLwhfICaFySIjdKG2751rZLmQ0pkoE=";
+  };
+  buildFlags = [ "linux" ];
+  makeFlags = [
+    "INSTROOT=${placeholder "out"}"
+    "LIBDIR=${placeholder "out"}/lib"
+    "INCDIR=${placeholder "out"}/include"
+    "MANDIR=${placeholder "out"}/man"
+  ];
+  preInstall = ''
+    mkdir -p $out/lib $out/include $out/man
+  '';
+  meta = with lib; {
+    homepage = "https://www.lysator.liu.se/~pen/pidentd/";
+    description = "simple RFC1413 client library";
+    maintainers = with maintainers; [
+      ezrizhu
+    ];
+    license = with licenses; [ publicDomain ];
+    platforms = platforms.linux;
+  };
+}
