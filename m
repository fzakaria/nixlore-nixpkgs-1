From: "Nuno Alves" <nuno.alves02@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] arpwatch: init at 3.6
Date: Mon, 04 Mar 2024 19:34:02 +0000
Message-ID: <293311.patch.3696e2a3c5a5@nixpkgs.nixlore.dev>
In-Reply-To: <293311@nixpkgs.nixlore.dev>
References: <293311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293311/commits/3696e2a3c5a58b149f4095065fc7cfc26dc7ffcf
X-GitHub-Login: nalves599
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arpwatch/package.nix | 38 ++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ar/arpwatch/package.nix

diff --git a/pkgs/by-name/ar/arpwatch/package.nix b/pkgs/by-name/ar/arpwatch/package.nix
new file mode 100644
index 000000000000..11c58e2ac5ee
--- /dev/null
+++ b/pkgs/by-name/ar/arpwatch/package.nix
@@ -0,0 +1,38 @@
+{ fetchurl
+, lib
+, libpcap
+, stdenv
+, system-sendmail
+, ...
+}:
+stdenv.mkDerivation rec {
+  pname = "arpwatch";
+  version = "3.6";
+
+  src = fetchurl {
+    url = "https://ee.lbl.gov/downloads/${pname}/${pname}-${version}.tar.gz";
+    sha256 = "sha256-+GUp/lf9taL/VBO8E8JFBj+Zs790JCH9MTMnIXW+gVY=";
+  };
+
+  patchPhase = ''
+    sed -i '1i#include <time.h>' report.c
+  '';
+
+  preInstall = ''
+    install -d -m 0755 $out/bin
+    install -d -m 0755 $out/etc/rc.d
+    install -d -m 0755 $out/share/man/man8
+  '';
+
+  configureFlags = [ "--sbindir=${placeholder "out"}/bin" ];
+
+  buildInputs = [ libpcap system-sendmail ];
+
+  meta = with lib; {
+    description = "Arpwatch tracks ethernet MAC addresses with their associated IP";
+    homepage = "https://ee.lbl.gov/";
+    license = licenses.bsd3;
+    mainProgram = "arpwatch";
+    maintainers = [ maintainers.nalves599 ];
+  };
+}
