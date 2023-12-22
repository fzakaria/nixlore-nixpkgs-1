From: "Leorize" <leorize+oss@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nftables: remove python patch
Date: Fri, 22 Dec 2023 20:02:45 +0000
Message-ID: <276123.patch.9b8156b4a44c@nixpkgs.nixlore.dev>
In-Reply-To: <276123@nixpkgs.nixlore.dev>
References: <276123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276123/commits/9b8156b4a44c6577392e58d0cc728966e933c0b9
X-GitHub-Login: alaviss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaced the patch with `--replace-fail` based on @quentinmit and
@Izorkin recommendation.
---
 .../linux/nftables/fix-py-libnftables.patch         | 13 -------------
 pkgs/os-specific/linux/nftables/python.nix          |  4 +---
 2 files changed, 1 insertion(+), 16 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/nftables/fix-py-libnftables.patch

diff --git a/pkgs/os-specific/linux/nftables/fix-py-libnftables.patch b/pkgs/os-specific/linux/nftables/fix-py-libnftables.patch
deleted file mode 100644
index 3ab1e5363019..000000000000
--- a/pkgs/os-specific/linux/nftables/fix-py-libnftables.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/py/src/nftables.py b/py/src/nftables.py
-index f1e43ade..9adcd1be 100644
---- a/py/src/nftables.py
-+++ b/py/src/nftables.py
-@@ -69,7 +69,7 @@ class Nftables:
- 
-     validator = None
- 
--    def __init__(self, sofile="libnftables.so.1"):
-+    def __init__(self, sofile="@out@/lib/libnftables.so.1"):
-         """Instantiate a new Nftables class object.
- 
-         Accepts a shared object file to open, by default standard search path
diff --git a/pkgs/os-specific/linux/nftables/python.nix b/pkgs/os-specific/linux/nftables/python.nix
index ea50e270d086..5c5770ebed4a 100644
--- a/pkgs/os-specific/linux/nftables/python.nix
+++ b/pkgs/os-specific/linux/nftables/python.nix
@@ -9,11 +9,9 @@ buildPythonPackage {
   inherit (nftables) version src;
   pyproject = true;
 
-  patches = [ ./fix-py-libnftables.patch ];
-
   postPatch = ''
     substituteInPlace "py/src/nftables.py" \
-      --subst-var-by "out" "${nftables}"
+      --replace-fail "libnftables.so.1" "${nftables}/lib/libnftables.so.1"
   '';
 
   setSourceRoot = "sourceRoot=$(echo */py)";
