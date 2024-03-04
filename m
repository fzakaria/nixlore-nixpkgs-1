From: "Nuno Alves" <nuno.alves02@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arpwatch: init at 3.6
Date: Mon, 04 Mar 2024 11:04:32 +0000
Message-ID: <293208.patch.56386d2dfce5@nixpkgs.nixlore.dev>
In-Reply-To: <293208@nixpkgs.nixlore.dev>
References: <293208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293208/commits/56386d2dfce5fd7164df79d6fdb38bc974d0811b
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
index 000000000000..6ba36d7339d8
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
+    hash = "sha256-+GUp/lf9taL/VBO8E8JFBj+Zs790JCH9MTMnIXW+gVY=";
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
+    maintainers = with maintainers; [ nalves599 ];
+  };
+}
