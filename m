From: "Jan Christoph Ebersbach" <jan-christoph.ebersbach@identinet.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] xautocfg: init at 1.2
Date: Mon, 19 Aug 2024 05:27:55 +0000
Message-ID: <335733.patch.87f1c2d25fda@nixpkgs.nixlore.dev>
In-Reply-To: <335733@nixpkgs.nixlore.dev>
References: <335733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335733/commits/87f1c2d25fda25730fba1e8f5f554db83d008ef5
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xautocfg/package.nix | 35 ++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/xa/xautocfg/package.nix

diff --git a/pkgs/by-name/xa/xautocfg/package.nix b/pkgs/by-name/xa/xautocfg/package.nix
new file mode 100644
index 000000000000..c157a6360363
--- /dev/null
+++ b/pkgs/by-name/xa/xautocfg/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libX11,
+  libXi,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xautocfg";
+  version = "1.2";
+  src = fetchFromGitHub {
+    owner = "SFTtech";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-NxfuBknNRicmEAPBeMaNb57gpM0y0t+JmNMKpSNzlQM=";
+  };
+
+  buildInputs = [
+    libX11
+    libXi
+  ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "MANPREFIX=$(out)"
+  ];
+
+  meta = {
+    homepage = "https://github.com/SFTtech/xautocfg";
+    description = "Automatic keyboard repeat rate configuration for new keyboards";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ jceb ];
+  };
+}
