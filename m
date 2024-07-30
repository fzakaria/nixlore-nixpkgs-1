From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-etcd: disable tests on aarch64
Date: Tue, 30 Jul 2024 13:01:57 +0000
Message-ID: <331082.patch.81a8cdd3196f@nixpkgs.nixlore.dev>
In-Reply-To: <331082@nixpkgs.nixlore.dev>
References: <331082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331082/commits/81a8cdd3196f89e0a66b8b8e2a32f19bcce9806c
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 is not fully supported, causing the build to fail due to test errors
---
 pkgs/development/python-modules/python-etcd/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/python-etcd/default.nix b/pkgs/development/python-modules/python-etcd/default.nix
index 05fe0b86069d..27d768c4e96e 100644
--- a/pkgs/development/python-modules/python-etcd/default.nix
+++ b/pkgs/development/python-modules/python-etcd/default.nix
@@ -9,6 +9,7 @@
   etcd_3_4,
   mock,
   pyopenssl,
+  stdenv,
 }:
 
 buildPythonPackage {
@@ -37,6 +38,9 @@ buildPythonPackage {
     pyopenssl
   ];
 
+  # arm64 is an unsupported platform on etcd 3.4. should be able to be removed on >= etcd 3.5
+  doCheck = !stdenv.isAarch64;
+
   preCheck = ''
     for file in "test_auth" "integration/test_simple"; do
       substituteInPlace src/etcd/tests/$file.py \
