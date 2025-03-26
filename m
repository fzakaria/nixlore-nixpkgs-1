From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unicode-idna: init at 16.0.0
Date: Wed, 26 Mar 2025 20:14:06 +0000
Message-ID: <393492.patch.9209c8e869c3@nixpkgs.nixlore.dev>
In-Reply-To: <393492@nixpkgs.nixlore.dev>
References: <393492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393492/commits/9209c8e869c3d9c21bc877dd06adb300f7c071ea
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unicode-idna/package.nix | 34 ++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/un/unicode-idna/package.nix

diff --git a/pkgs/by-name/un/unicode-idna/package.nix b/pkgs/by-name/un/unicode-idna/package.nix
new file mode 100644
index 000000000000..07fe5ca5e945
--- /dev/null
+++ b/pkgs/by-name/un/unicode-idna/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "unicode-idna";
+  version = "16.0.0";
+
+  src = fetchurl {
+    url = "https://www.unicode.org/Public/idna/${finalAttrs.version}/IdnaMappingTable.txt";
+    hash = "sha256-bbLvTtNfOz3nTrwuAEBKlgf3bUmfV2uNQEPPFPHtF1w=";
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/unicode/idna
+    cp -r $src $out/share/unicode/idna/IdnaMappingTable.txt
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "unicode IDNA compatible processing data";
+    homepage = "http://www.unicode.org/reports/tr46/";
+    license = lib.licenses.unicode-dfs-2016;
+    maintainers = with lib.maintainers; [ jopejoe1 ];
+    platforms = lib.platforms.all;
+  };
+})
