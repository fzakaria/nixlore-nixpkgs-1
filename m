From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.directv: fix build
Date: Tue, 13 May 2025 19:14:05 +0000
Message-ID: <406827.patch.ea6add9ecb45@nixpkgs.nixlore.dev>
In-Reply-To: <406827@nixpkgs.nixlore.dev>
References: <406827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406827/commits/ea6add9ecb45377e554bf736ae443442f66a08fe
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/directv/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/directv/default.nix b/pkgs/development/python-modules/directv/default.nix
index 43a1a1d0e655..57913059cfb9 100644
--- a/pkgs/development/python-modules/directv/default.nix
+++ b/pkgs/development/python-modules/directv/default.nix
@@ -21,6 +21,12 @@ buildPythonPackage rec {
     sha256 = "19jckf6qvl8fwi8yff1qy8c44xdz3zpi1ip1md6zl2c503qc91mk";
   };
 
+  postPatch = ''
+    # TypeError: 'Timeout' object does not support the context manager protocol
+    substituteInPlace directv/directv.py \
+      --replace-fail "with async_timeout.timeout" "async with async_timeout.timeout"
+  '';
+
   propagatedBuildInputs = [
     aiohttp
     yarl
