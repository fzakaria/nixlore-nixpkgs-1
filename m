From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmph: init at 2.0.2
Date: Mon, 31 Mar 2025 16:37:35 +0000
Message-ID: <394955.patch.eed38c7f7458@nixpkgs.nixlore.dev>
In-Reply-To: <394955@nixpkgs.nixlore.dev>
References: <394955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394955/commits/eed38c7f7458636659b41075e110159b98da6d10
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmph/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/cm/cmph/package.nix

diff --git a/pkgs/by-name/cm/cmph/package.nix b/pkgs/by-name/cm/cmph/package.nix
new file mode 100644
index 000000000000..6780c294ecc5
--- /dev/null
+++ b/pkgs/by-name/cm/cmph/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cmph";
+  version = "2.0.2";
+
+  src = fetchurl {
+    url = "https://deac-ams.dl.sourceforge.net/project/cmph/v${finalAttrs.version}/cmph-${finalAttrs.version}.tar.gz";
+    hash = "sha256-Nl8egFZADUYPHue/r9vzfV7mx46PRyO/SzwIHIlzPx4=";
+  };
+
+  meta = {
+    description = "Free minimal perfect hash C library, providing several algorithms in the literature in a consistent, ease to use, API";
+    homepage = "https://sourceforge.net/projects/cmph/";
+    license = with lib.licenses; [
+      gpl2
+      mpl11
+    ];
+    maintainers = with lib.maintainers; [ drupol ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
