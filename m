From: "Enric Morales" <me@enric.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] librandombytes: add regression test script
Date: Thu, 13 Jun 2024 17:37:44 +0000
Message-ID: <319618.patch.e30c49b3be02@nixpkgs.nixlore.dev>
In-Reply-To: <319618@nixpkgs.nixlore.dev>
References: <319618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319618/commits/e30c49b3be02df5bbb46638771a5c182e9752ee2
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 crosstest.sh | 8 ++++++++
 1 file changed, 8 insertions(+)
 create mode 100755 crosstest.sh

diff --git a/crosstest.sh b/crosstest.sh
new file mode 100755
index 000000000000..b0caf1749969
--- /dev/null
+++ b/crosstest.sh
@@ -0,0 +1,8 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash
+set -eux
+
+nix-build -A "librandombytes"
+nix-build -I nixpkgs=$PWD -E 'with import <nixpkgs> {}; librandombytes.override({stdenv = clangStdenv;})'
+nix-build -A "pkgsCross.aarch64-multiplatform.librandombytes"
+nix-build -I nixpkgs=$PWD -E 'with import <nixpkgs> {}; pkgsCross.aarch64-multiplatform.librandombytes.override({stdenv = clangStdenv;})'
