From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyzmq: fix build
Date: Sat, 14 Sep 2024 11:39:46 +0000
Message-ID: <341813.patch.4c41851f2390@nixpkgs.nixlore.dev>
In-Reply-To: <341813@nixpkgs.nixlore.dev>
References: <341813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341813/commits/4c41851f239037ffd58a0655c7a0ad26c192fc2f
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested building a few packages that depend on it too: circus,
jupyter-client, logbook, partd, rpcq, tornado, zerorpc.

Fixes: e597af558361 ("zeromq: enable curve support")
---
 pkgs/development/python-modules/pyzmq/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyzmq/default.nix b/pkgs/development/python-modules/pyzmq/default.nix
index 6c4b8076294f..a0495c9b0674 100644
--- a/pkgs/development/python-modules/pyzmq/default.nix
+++ b/pkgs/development/python-modules/pyzmq/default.nix
@@ -18,6 +18,7 @@
   python,
   pythonOlder,
   tornado,
+  libsodium,
   zeromq,
   pytest-asyncio,
 }:
@@ -44,7 +45,10 @@ buildPythonPackage rec {
 
   dontUseCmakeConfigure = true;
 
-  buildInputs = [ zeromq ];
+  buildInputs = [
+    libsodium
+    zeromq
+  ];
 
   dependencies = lib.optionals isPyPy [ cffi ];
 
