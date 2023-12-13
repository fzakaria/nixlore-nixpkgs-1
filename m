From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jbig2dec: Fix cross-compilation
Date: Wed, 13 Dec 2023 16:37:02 +0000
Message-ID: <274011.patch.170a2beda748@nixpkgs.nixlore.dev>
In-Reply-To: <274011@nixpkgs.nixlore.dev>
References: <274011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274011/commits/170a2beda7488fce3f8484727f5b35e46ed31bb2
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/jbig2dec/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/jbig2dec/default.nix b/pkgs/development/libraries/jbig2dec/default.nix
index 13059088d25c..c99519341ea9 100644
--- a/pkgs/development/libraries/jbig2dec/default.nix
+++ b/pkgs/development/libraries/jbig2dec/default.nix
@@ -14,6 +14,11 @@ stdenv.mkDerivation rec {
   '';
 
   preConfigure = ''
+    # Strip ./configure invocation from autogen (which create some required
+    # files), and allow default mechanism to call ./configure with all required
+    # arguments
+    sed -i '$d' autogen.sh
+
     ./autogen.sh
   '';
 
