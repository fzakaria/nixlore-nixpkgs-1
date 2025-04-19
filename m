From: "Julie B." <no-reply@bbjubjub.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electrum-ltc: fix build
Date: Sat, 19 Apr 2025 09:33:51 +0000
Message-ID: <400016.patch.449731d58e6a@nixpkgs.nixlore.dev>
In-Reply-To: <400016@nixpkgs.nixlore.dev>
References: <400016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400016/commits/449731d58e6a84cd861a6f8c5c0c0349d70e4850
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/electrum/ltc-aiorpcX-version-bump.patch            | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/electrum/ltc-aiorpcX-version-bump.patch b/pkgs/applications/misc/electrum/ltc-aiorpcX-version-bump.patch
index 8c7af75a5406..a726ca678c59 100644
--- a/pkgs/applications/misc/electrum/ltc-aiorpcX-version-bump.patch
+++ b/pkgs/applications/misc/electrum/ltc-aiorpcX-version-bump.patch
@@ -23,7 +23,7 @@ index 04b0a77f3..2330ea921 100644
  protobuf>=3.12
  qdarkstyle>=2.7
 -aiorpcx>=0.22.0,<0.23
-+aiorpcx>=0.22.0,<0.24
++aiorpcx>=0.22.0
  aiohttp>=3.3.0,<4.0.0
  aiohttp_socks>=0.3
  certifi
@@ -31,14 +31,12 @@ diff --git a/run_electrum b/run_electrum
 index a1b30f29e..cb22f8724 100755
 --- a/run_electrum
 +++ b/run_electrum
-@@ -67,8 +67,8 @@ def check_imports():
+@@ -67,8 +67,6 @@ def check_imports():
          import aiorpcx
      except ImportError as e:
          sys.exit(f"Error: {str(e)}. Try 'sudo python3 -m pip install <module-name>'")
 -    if not ((0, 22, 0) <= aiorpcx._version < (0, 23)):
 -        raise RuntimeError(f'aiorpcX version {aiorpcx._version} does not match required: 0.22.0<=ver<0.23')
-+    if not ((0, 22, 0) <= aiorpcx._version < (0, 24)):
-+        raise RuntimeError(f'aiorpcX version {aiorpcx._version} does not match required: 0.22.0<=ver<0.24')
      # the following imports are for pyinstaller
      from google.protobuf import descriptor
      from google.protobuf import message
