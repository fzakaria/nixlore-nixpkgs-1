From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] ceph: hack-fix build
Date: Wed, 26 Mar 2025 21:09:59 +0000
Message-ID: <393510.patch.b54de544e60a@nixpkgs.nixlore.dev>
In-Reply-To: <393510@nixpkgs.nixlore.dev>
References: <393510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393510/commits/b54de544e60a2b1bf09261fcc2aa6cbae0c0611c
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We surely don't need docs in the overridden pyopenssl.
https://hydra.nixos.org/build/287563868/nixlog/1/tail

(cherry picked from commit 7e259cee4d0119361acfe375e827f83edfcbd0c9)
---
 pkgs/tools/filesystems/ceph/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index b5ba4edafe9b..f0d4dd17e281 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -19,6 +19,7 @@
   nasm,
   pkg-config,
   which,
+  openssl,
 
   # Tests
   nixosTests,
@@ -261,6 +262,9 @@ let
           propagatedBuildInputs = old.propagatedBuildInputs or [ ] ++ [
             self.flaky
           ];
+          # hack: avoid building docs due to incompatibility with current sphinx
+          nativeBuildInputs = [ openssl ]; # old.nativeBuildInputs but without sphinx*
+          outputs = lib.filter (o: o != "doc") old.outputs;
         });
 
         fastapi = super.fastapi.overridePythonAttrs (old: rec {
