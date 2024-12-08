From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] esphome: fix font component support
Date: Sun, 08 Dec 2024 14:33:04 +0000
Message-ID: <363236.patch.6db7d02ec9da@nixpkgs.nixlore.dev>
In-Reply-To: <363236@nixpkgs.nixlore.dev>
References: <363236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363236/commits/6db7d02ec9daded76bb1d05b8609c0e90078da20
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs retired the protobuf library version we need for esphome, so now
we can only use the native python implementation until its gflanguages
dependency catches up again.

Closes: #362193
---
 pkgs/tools/misc/esphome/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/esphome/default.nix b/pkgs/tools/misc/esphome/default.nix
index b0e67470f570..ba243c4613a0 100644
--- a/pkgs/tools/misc/esphome/default.nix
+++ b/pkgs/tools/misc/esphome/default.nix
@@ -106,6 +106,8 @@ python.pkgs.buildPythonApplication rec {
     "--prefix PYTHONPATH : ${python.pkgs.makePythonPath dependencies}" # will show better error messages
     "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ stdenv.cc.cc ]}"
     "--set ESPHOME_USE_SUBPROCESS ''"
+    # https://github.com/NixOS/nixpkgs/issues/362193
+    "--set PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION 'python'"
   ];
 
   # Needed for tests
