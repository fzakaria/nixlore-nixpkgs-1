From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] libertine-g: init at 2012-01-16
Date: Sun, 19 May 2024 22:11:09 +0000
Message-ID: <312998.patch.b1f998f5c770@nixpkgs.nixlore.dev>
In-Reply-To: <312998@nixpkgs.nixlore.dev>
References: <312998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312998/commits/b1f998f5c7704ec0f88586d4f77a012ee3c9c444
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libertine-g/package.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/li/libertine-g/package.nix

diff --git a/pkgs/by-name/li/libertine-g/package.nix b/pkgs/by-name/li/libertine-g/package.nix
new file mode 100644
index 000000000000..6265f3e7df47
--- /dev/null
+++ b/pkgs/by-name/li/libertine-g/package.nix
@@ -0,0 +1,23 @@
+{ lib, stdenv, fetchzip }:
+
+stdenv.mkDerivation {
+  pname = "linux-libertine-g";
+  version = "2012-01-16";
+
+  src = fetchzip {
+    url = "http://www.numbertext.org/linux/e7a384790b13c29113e22e596ade9687-LinLibertineG-20120116.zip";
+    hash = "sha256-UGTB7jsI6peivCtEt96RCSi5XHCrnjCSs0Ud5bF7uxk=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/fonts/truetype
+    cp -r *.ttf $out/share/fonts/truetype
+  '';
+
+  meta = {
+    description = "Graphite versions of Linux Libertine and Linux Biolinum font families for LibreOffice and OpenOffice.org";
+    homepage = "https://numbertext.org/linux/";
+    maintainers = [];
+    license = lib.licenses.ofl;
+  };
+}
