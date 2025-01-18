From: "QuincePie" <flaky@quincepie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] urbackup-server: init at 2.5.33
Date: Sat, 18 Jan 2025 08:18:20 +0000
Message-ID: <374743.patch.c130a4209716@nixpkgs.nixlore.dev>
In-Reply-To: <374743@nixpkgs.nixlore.dev>
References: <374743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374743/commits/c130a420971637e8a55ccb6de64c88781ca28895
X-GitHub-Login: Quince-Pie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urbackup-server/package.nix | 59 +++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/ur/urbackup-server/package.nix

diff --git a/pkgs/by-name/ur/urbackup-server/package.nix b/pkgs/by-name/ur/urbackup-server/package.nix
new file mode 100644
index 000000000000..1655c9a03ed5
--- /dev/null
+++ b/pkgs/by-name/ur/urbackup-server/package.nix
@@ -0,0 +1,59 @@
+{
+  cryptopp,
+  curl,
+  fetchzip,
+  fuse,
+  lib,
+  pkg-config,
+  sqlite,
+  stdenv,
+  withMountVhd ? false,
+  zlib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "urbackup-server";
+  version = "2.5.33";
+
+  src = fetchzip {
+    url = "https://hndl.urbackup.org/Server/${version}/urbackup-server-${version}.tar.gz";
+    hash = "sha256-XfVQaeenNvQwf0WsWSnUKR5SrdsSGho7UhhXmoHWoYU=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    cryptopp
+    curl
+    sqlite
+    zlib
+  ] ++ lib.optionals (withMountVhd) [ fuse ];
+
+  configureFlags = [
+    "--with-crypto-prefix=${cryptopp.dev}"
+    "--enable-packaging"
+  ] ++ lib.optionals (withMountVhd) [ "--with-mountvhd" ];
+
+  enableParallelBuilding = true;
+
+  postPatch = ''
+    # prevent chmod failure. setuid is set in the service.
+    substituteInPlace Makefile.in \
+    --replace-fail "chmod +s" "# chmod +s"
+
+    # Adjust statedir at compile time for systemd service.
+    substituteInPlace Makefile.in \
+    --replace-fail "-DVARDIR='\"\$(localstatedir)\"'"  "-DVARDIR='\"/var/lib\"'"
+  '';
+
+  meta = {
+    description = "Easy to setup Open Source client/server backup system";
+    longDescription = "An easy to setup Open Source client/server backup system, that through a combination of image and file backups accomplishes both data safety and a fast restoration time";
+    homepage = "https://www.urbackup.org/index.html";
+    license = lib.licenses.agpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ quincepie ];
+  };
+}
