From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jbig2dec: Fix cross-compilation
Date: Mon, 11 Dec 2023 18:39:17 +0000
Message-ID: <273610.patch.653269d617ef@nixpkgs.nixlore.dev>
In-Reply-To: <273610@nixpkgs.nixlore.dev>
References: <273610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273610/commits/653269d617ef435507b95d3ace4d8277c98f9055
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
 
