From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] windowmaker.dockapps.wmsystemtray: init at 1.4
Date: Tue, 20 Aug 2024 01:10:52 +0000
Message-ID: <335961.patch.d19e6c259a3c@nixpkgs.nixlore.dev>
In-Reply-To: <335961@nixpkgs.nixlore.dev>
References: <335961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335961/commits/d19e6c259a3ce813c26647853a8cf6593d5676ad
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dockapps/wmsystemtray/package.nix         | 56 +++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray/package.nix

diff --git a/pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray/package.nix b/pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray/package.nix
new file mode 100644
index 000000000000..ed6d4f5d2014
--- /dev/null
+++ b/pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  fetchurl,
+  libX11,
+  libXext,
+  libXfixes,
+  libXmu,
+  libXpm,
+  pkg-config,
+  stdenv,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wmsystemtray";
+  version = "1.4";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/project/wmsystemtray/wmsystemtray/wmsystemtray-${finalAttrs.version}.tar.gz";
+    hash = "sha256-jt70NpHp//BxAA4pFmx8GtQgwJVukGgVEGHogcisl+k=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libX11
+    libXext
+    libXfixes
+    libXmu
+    libXpm
+  ];
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  strictDeps = true;
+
+  passthru = {
+    tests = {
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+        command = "wmsystemtray -V";
+      };
+    };
+  };
+
+  meta = {
+    homepage = "http://wmsystemtray.sourceforge.net";
+    description = "System tray for Windowmaker";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.linux;
+  };
+})
