From: "D3vil0p3r" <crazysnob@live.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbfio: init at 20221025
Date: Sun, 28 Jan 2024 12:21:40 +0000
Message-ID: <284502.patch.7af8fbf809ec@nixpkgs.nixlore.dev>
In-Reply-To: <284502@nixpkgs.nixlore.dev>
References: <284502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284502/commits/7af8fbf809ece170a6c2b6f62743ab0d4e3909f1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 68ab6300bf2ab5dec8681fa6ac70c1bebcffcbe9)
---
 pkgs/by-name/li/libbfio/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/li/libbfio/package.nix

diff --git a/pkgs/by-name/li/libbfio/package.nix b/pkgs/by-name/li/libbfio/package.nix
new file mode 100644
index 000000000000..ccc4c640677c
--- /dev/null
+++ b/pkgs/by-name/li/libbfio/package.nix
@@ -0,0 +1,29 @@
+{ lib
+, fetchzip
+, fetchpatch
+, stdenv
+, gettext
+, libtool
+, pkg-config
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libbfio";
+  version = "20221025";
+
+  src = fetchzip {
+    url = "https://github.com/libyal/libbfio/releases/download/${finalAttrs.version}/libbfio-alpha-${finalAttrs.version}.tar.gz";
+    hash = "sha256-SwKQlmifyUo49yvo8RV+0nfvScPY5u+UrwjRZK2+qAg=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ gettext libtool ];
+
+  meta = {
+    description = "Library to provide basic file input/output abstraction";
+    homepage = "https://github.com/libyal/libbfio";
+    license = with lib.licenses; [ gpl3Plus lgpl3Plus ];
+    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    platforms = with lib.platforms; unix ++ windows;
+  };
+})
