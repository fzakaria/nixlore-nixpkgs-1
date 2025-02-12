From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openbsd.wall: init
Date: Wed, 12 Feb 2025 19:55:04 +0000
Message-ID: <381531.patch.f3f5493bce54@nixpkgs.nixlore.dev>
In-Reply-To: <381531@nixpkgs.nixlore.dev>
References: <381531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381531/commits/f3f5493bce5467e1c22b664d94ca38f85509b6cf
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/wall.nix | 9 +++++++++
 1 file changed, 9 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/wall.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/wall.nix b/pkgs/os-specific/bsd/openbsd/pkgs/wall.nix
new file mode 100644
index 000000000000..a579efb9a8d5
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/wall.nix
@@ -0,0 +1,9 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "usr.bin/wall";
+
+  postPatch = ''
+    sed -i /BINMODE/d $BSDSRCDIR/usr.bin/wall/Makefile
+    sed -i /BINGRP/d $BSDSRCDIR/usr.bin/wall/Makefile
+  '';
+}
