From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dbip-asn-lite: init at 2024-10
Date: Sun, 20 Oct 2024 08:04:28 +0000
Message-ID: <349963.patch.6ed737602113@nixpkgs.nixlore.dev>
In-Reply-To: <349963@nixpkgs.nixlore.dev>
References: <349963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349963/commits/6ed737602113d086ef3417dbcbe69d94b7c516e4
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbip-asn-lite/package.nix | 35 +++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/db/dbip-asn-lite/package.nix

diff --git a/pkgs/by-name/db/dbip-asn-lite/package.nix b/pkgs/by-name/db/dbip-asn-lite/package.nix
new file mode 100644
index 000000000000..8d844d3972d4
--- /dev/null
+++ b/pkgs/by-name/db/dbip-asn-lite/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "dbip-asn-lite";
+  version = "2024-10";
+
+  src = fetchurl {
+    url = "https://download.db-ip.com/free/dbip-asn-lite-${finalAttrs.version}.mmdb.gz";
+    hash = "sha256-zfBRxZ6xwIrOC6MrmtbfKrIK7jxMD/1EMOgQDON6nPw=";
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preBuild
+
+    gzip -c -d "$src" > dbip-asn-lite.mmdb
+    install -Dm444 dbip-asn-lite.mmdb "$out/share/dbip/dbip-asn-lite.mmdb"
+
+    runHook postBuild
+  '';
+
+  passthru.mmdb = "${finalAttrs.finalPackage}/share/dbip/dbip-asn-lite.mmdb";
+
+  meta = {
+    description = "Free IP to ASN Lite database by DB-IP";
+    homepage = "https://db-ip.com/db/download/ip-to-asn-lite";
+    license = lib.licenses.cc-by-40;
+    maintainers = with lib.maintainers; [ Guanran928 ];
+    platforms = lib.platforms.all;
+  };
+})
