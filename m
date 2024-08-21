From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] giza: init at 1.4.1
Date: Wed, 21 Aug 2024 09:21:57 +0000
Message-ID: <336295.patch.3f1e3e5ccd31@nixpkgs.nixlore.dev>
In-Reply-To: <336295@nixpkgs.nixlore.dev>
References: <336295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336295/commits/3f1e3e5ccd312d41634867d371ccf24e9a8db4fb
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/giza/package.nix | 42 ++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/gi/giza/package.nix

diff --git a/pkgs/by-name/gi/giza/package.nix b/pkgs/by-name/gi/giza/package.nix
new file mode 100644
index 000000000000..1658970c8b33
--- /dev/null
+++ b/pkgs/by-name/gi/giza/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  gfortran,
+  cairo,
+  freetype,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "giza";
+  version = "1.4.1";
+
+  src = fetchFromGitHub {
+    owner = "danieljprice";
+    repo = "giza";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-spb46IoySf6DM454adcWmqqLlzNA2HK9z29TzOCECJ4=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    gfortran
+  ];
+
+  buildInputs = [
+    cairo
+    freetype
+  ];
+
+  meta = {
+    description = "Scientific plotting library for C/Fortran";
+    inherit (finalAttrs.src.meta) homepage;
+    changelog = "${finalAttrs.src.meta.homepage}/blob/${finalAttrs.src.rev}/ChangeLog";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ doronbehar ];
+    platforms = lib.platforms.all;
+  };
+})
