From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schilytools: init at 2024-03-21
Date: Tue, 16 Apr 2024 20:24:37 +0000
Message-ID: <304628.patch.e54b016d636b@nixpkgs.nixlore.dev>
In-Reply-To: <304628@nixpkgs.nixlore.dev>
References: <304628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304628/commits/e54b016d636ba40a1d5733fa0b78d935b12af49a
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schilytools/package.nix | 40 +++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/sc/schilytools/package.nix

diff --git a/pkgs/by-name/sc/schilytools/package.nix b/pkgs/by-name/sc/schilytools/package.nix
new file mode 100644
index 000000000000..22fdc5529cee
--- /dev/null
+++ b/pkgs/by-name/sc/schilytools/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "schilytools";
+  version = "2024-03-21";
+
+  src = fetchurl {
+    url = "https://codeberg.org/schilytools/schilytools/releases/download/${finalAttrs.version}/schily-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-dtsCLkUMF5GgDml4C1XRii4/w5tf+HCZZDP4cxIDICQ=";
+  };
+
+  postPatch = ''
+    substituteInPlace RULES/rules.prg \
+      --replace-fail "/bin/" ""
+  '';
+
+  dontConfigure = true;
+
+  makeFlags = [
+    # TODO: Try to unset DESTDIR, according to #65718
+    "DESTDIR=${placeholder "out"}"
+    "INS_BASE=/"
+  ];
+
+  meta = {
+    description = "Collection of tools written or formerly managed by Jörg Schilling";
+    homepage = "https://codeberg.org/schilytools/schilytools";
+    license = with lib.licenses; [
+      cddl
+      lgpl21Only
+      gpl2Only
+    ];
+    maintainers = with lib.maintainers; [ wegank ];
+    platforms = lib.platforms.all;
+  };
+})
