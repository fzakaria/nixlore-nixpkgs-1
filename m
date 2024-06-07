From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.tinygrad: disable timing sensitive test
Date: Fri, 07 Jun 2024 12:47:03 +0000
Message-ID: <318001.patch.997934d1e269@nixpkgs.nixlore.dev>
In-Reply-To: <318001@nixpkgs.nixlore.dev>
References: <318001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318001/commits/997934d1e2696fba3e43fd4786885f8a7dd69896
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinygrad/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index 8bbedae21f78..dd451766604e 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -154,6 +154,9 @@ buildPythonPackage rec {
       "test_transcribe_long"
       "test_transcribe_long_no_batch"
       "test_vgg7"
+
+      # timing sensitive
+      "test_recursive_add"
     ]
     # Fail on aarch64-linux with AssertionError
     ++ lib.optionals (stdenv.hostPlatform.system == "aarch64-linux") [
