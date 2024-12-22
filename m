From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pyzmq: disable flaky tests
Date: Sun, 22 Dec 2024 01:04:06 +0000
Message-ID: <367255.patch.be63334c99a5@nixpkgs.nixlore.dev>
In-Reply-To: <367255@nixpkgs.nixlore.dev>
References: <367255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367255/commits/be63334c99a59c059ec3165b7f99d8c9efc0678e
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3 tests are marked as flaky and fail periodically on hydra, disable
them. Alternatively, adding pytest-rerunfailures package will enable the
tests to be rerun (they are marked as `rerun=3`) but just disable them
all together.

before:
collected 364 items / 81 deselected / 1 skipped / 283 selected
after:
collected 364 items / 84 deselected / 1 skipped / 280 selected

https://github.com/pytest-dev/pytest-rerunfailures
https://cache.nixos.org/log/ja0w2jni5qzlgrzp2sjl67rcjzrxxz0r-python3.13-pyzmq-26.2.0.drv
---
 pkgs/development/python-modules/pyzmq/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pyzmq/default.nix b/pkgs/development/python-modules/pyzmq/default.nix
index e47570dd9b06..6f7ecf6b10b6 100644
--- a/pkgs/development/python-modules/pyzmq/default.nix
+++ b/pkgs/development/python-modules/pyzmq/default.nix
@@ -63,6 +63,11 @@ buildPythonPackage rec {
     rm -r zmq
   '';
 
+  pytestFlagsArray = [
+    "-m"
+    "'not flaky'"
+  ];
+
   disabledTests = [
     # Tests hang
     "test_socket"
