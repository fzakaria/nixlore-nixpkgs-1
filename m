From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotherside: init at 0.9.0
Date: Sun, 21 Jan 2024 13:09:26 +0000
Message-ID: <282582.patch.92ea95bfe87b@nixpkgs.nixlore.dev>
In-Reply-To: <282582@nixpkgs.nixlore.dev>
References: <282582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282582/commits/92ea95bfe87b07f2efaa97e2f9fdfb87af66df14
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotherside/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/do/dotherside/package.nix

diff --git a/pkgs/by-name/do/dotherside/package.nix b/pkgs/by-name/do/dotherside/package.nix
new file mode 100644
index 000000000000..921bafb9da38
--- /dev/null
+++ b/pkgs/by-name/do/dotherside/package.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, fetchFromGitHub, cmake, qt5 }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "DOtherSide";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "filcuc";
+    repo = "DOtherSide";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-o6RMjJz9vtfCsm+F9UYIiYPEaQn+6EU5jOTLhNHCwo4=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ qt5.qtbase qt5.qtdeclarative ];
+
+  dontWrapQtApps = true;
+
+  meta = finalAttrs.src.meta // {
+    description =
+      "C language library for creating bindings for the Qt QML language";
+    homepage = "https://github.com/filcuc/DOtherSide";
+    maintainers = with lib.maintainers; [ ehmry ];
+    license = lib.licenses.lgpl3Only;
+  };
+})
