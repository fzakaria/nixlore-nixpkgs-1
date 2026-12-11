From: "sebsgent" <sebsgent@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyln-proto: build against bitstring 4.4.0
Date: Fri, 11 Dec 2026 22:02:03 +0000
Message-ID: <601051.patch.67f3bc4cb64d@nixpkgs.nixlore.dev>
In-Reply-To: <601051@nixpkgs.nixlore.dev>
References: <601051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601051/commits/67f3bc4cb64d26b407086504309c4c4a8568608f
X-GitHub-Login: sebsgent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/pyln-proto/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyln-proto/default.nix b/pkgs/development/python-modules/pyln-proto/default.nix
index 11aa16977ab8..d65f7267a3af 100644
--- a/pkgs/development/python-modules/pyln-proto/default.nix
+++ b/pkgs/development/python-modules/pyln-proto/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   hatchling,
   base58,
-  bitstring,
+  bitstring_4,
   coincurve,
   cryptography,
   pysocks,
@@ -40,7 +40,10 @@ buildPythonPackage rec {
 
   dependencies = [
     base58
-    bitstring
+    # Uses bitstring.ConstBitStream, which was removed in bitstring 5.
+    # Upstream pins bitstring 4.4.0 in uv.lock; switch back to bitstring
+    # once pyln-proto supports bitstring 5.
+    bitstring_4
     coincurve
     cryptography
     pysocks
