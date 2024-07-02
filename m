From: "Enric Morales" <me@enric.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icestudio: init at 0.12
Date: Tue, 02 Jul 2024 14:54:52 +0000
Message-ID: <324068.patch.20788f0673f8@nixpkgs.nixlore.dev>
In-Reply-To: <324068@nixpkgs.nixlore.dev>
References: <324068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324068/commits/20788f0673f8542011a74bc67b2d166cbce011dd
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Abdullah Imad <me@imad.nyc>
Co-authored-by: Alberto Merino <amerinor01@gmail.com>
Co-authored-by: Enric Morales <me@enric.me>
Co-authored-by: Jack Leightcap <jack@leightcap.com>
Co-authored-by: Roland Coeurjoly <rolandcoeurjoly@gmail.com>
Signed-off-by: Jack Leightcap <jack@leightcap.com>
---
 pkgs/by-name/ic/icestudio/package.nix | 30 +++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ic/icestudio/package.nix

diff --git a/pkgs/by-name/ic/icestudio/package.nix b/pkgs/by-name/ic/icestudio/package.nix
new file mode 100644
index 000000000000..474ac6c3982d
--- /dev/null
+++ b/pkgs/by-name/ic/icestudio/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+appimageTools.wrapType2 rec {
+  pname = "icestudio";
+  version = "0.12";
+
+  src = fetchurl {
+    url = "https://github.com/FPGAwars/icestudio/releases/download/v${version}/icestudio-${version}-linux64.AppImage";
+    hash = "sha256-s+hvD+S2f30u8GrYadFOIjexmyicw6bOlFOvyYyjHeE=";
+  };
+  extraPkgs = pkgs: [ pkgs.python3 ];
+
+  meta = {
+    description = "Visual editor for open FPGA boards";
+    homepage = "https://github.com/FPGAwars/icestudio";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [
+      imadnyc
+      jleightcap
+      amerino
+      rcoeurjoly
+    ];
+    mainProgram = "icestudio";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
