From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3: disallow compiler wrapper and apple-sdk at runtime
Date: Sat, 12 Dec 2026 03:41:56 +0000
Message-ID: <601154.patch.e6fa76ff7488@nixpkgs.nixlore.dev>
In-Reply-To: <601154@nixpkgs.nixlore.dev>
References: <601154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601154/commits/e6fa76ff748899ff39c594a220b2b7f84058856a
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex-6.3-Astra high
---
 pkgs/development/interpreters/python/cpython/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 24374a78d999..c8cabe03140e 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -818,6 +818,12 @@ stdenv.mkDerivation (finalAttrs: {
       buildPackages.bashNonInteractive
     ];
 
+  disallowedRequisites = optionals (isStripped finalAttrs) (
+    [ stdenv.cc ]
+    # Referring to apple-sdk directly creates a cycle during Darwin bootstrap.
+    ++ lib.optional (stdenv.cc ? fallback_sdk) stdenv.cc.fallback_sdk
+  );
+
   # Optionally set allowedReferences to guarantee minimal dependencies
   # Allows python3Minimal to stay minimal and not have deps added by accident
   # Doesn't do anything if allowedReferenceNames is empty (was not set)
