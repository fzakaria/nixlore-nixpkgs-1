From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/28] inherit cleanup since subnet mask was removed.
Date: Wed, 27 Mar 2024 04:33:24 +0000
Message-ID: <299409.patch.c27b3d670716@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409/commits/c27b3d67071628dec7739c51dcda614ff3048804
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/network/internal.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/lib/network/internal.nix b/lib/network/internal.nix
index dd7f6acf6395..32a03e552a33 100644
--- a/lib/network/internal.nix
+++ b/lib/network/internal.nix
@@ -3,21 +3,13 @@ let
   inherit (lib)
     concatStringsSep
     elemAt
-    genList
-    mod
     range
-    reverseList
     toInt
     ;
 
-  inherit (builtins)
-    all
-    any
-    foldl'
-    toString
-    ;
+  inherit (builtins) all any foldl';
 in
-rec {
+{
   common = {
     /**
       Given a base and exponent, calculates base raised to the exponent.
