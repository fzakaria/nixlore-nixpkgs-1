From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tests.cross.sanity: add pkgs.pkgsMusl.pkgsCross.gnu64.hello
Date: Mon, 23 Oct 2023 08:09:04 +0000
Message-ID: <262876.patch.79c1312eb35d@nixpkgs.nixlore.dev>
In-Reply-To: <262876@nixpkgs.nixlore.dev>
References: <262876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262876/commits/79c1312eb35dee56d29a176a3d799a6699d6a5c4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/cross/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
index ff83aedca123..faace8fe91d0 100644
--- a/pkgs/test/cross/default.nix
+++ b/pkgs/test/cross/default.nix
@@ -144,6 +144,10 @@ let
     pkgs.pkgsCross.mips64el-linux-gnuabi64.stdenv
     pkgs.pkgsCross.mips64el-linux-gnuabin32.stdenv
     pkgs.pkgsCross.mingwW64.stdenv
+
+    # musl-to-glibc cross on the same architecture tends to turn up
+    # lots of interesting corner cases
+    pkgs.pkgsMusl.pkgsCross.gnu64.hello
   ];
 
 in {
