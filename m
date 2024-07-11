From: "chiroptical" <chiroptical@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/55] erlang_27: 27.0 -> 27.0.1
Date: Thu, 11 Jul 2024 15:08:33 +0000
Message-ID: <326331.patch.c8dee94c667d@nixpkgs.nixlore.dev>
In-Reply-To: <326331@nixpkgs.nixlore.dev>
References: <326331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326331/commits/c8dee94c667dde213a4ead691323ca8b1454a11c
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/erlang/27.nix          |  4 ++--
 .../interpreters/erlang/generic-builder.nix          | 12 +-----------
 2 files changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/27.nix b/pkgs/development/interpreters/erlang/27.nix
index a6c12ce197a6..bf392920d555 100644
--- a/pkgs/development/interpreters/erlang/27.nix
+++ b/pkgs/development/interpreters/erlang/27.nix
@@ -1,6 +1,6 @@
 { mkDerivation }:
 
 mkDerivation {
-  version = "27.0";
-  sha256 = "sha256-YZWBLcpkm8B4sjoQO7I9ywXcmxXL+Dvq/JYsLsr7TO0=";
+  version = "27.0.1";
+  sha256 = "sha256-Lp6J9eq6RXDi0RRjeVO/CIa4h/m7/fwOp/y0u0sTdFQ=";
 }
diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index ff8aadf90980..f35318735482 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -122,20 +122,10 @@ stdenv.mkDerivation ({
   '';
 
   # For OTP 27+ we need ex_doc to build the documentation
-  # When exdocSupport is enabled, grab the raw ex_doc executable from the exdoc
-  # derivation. Next, patch the first line to use the escript that will be
-  # built during the build phase of this derivation. Finally, building the
-  # documentation requires the erlang-logo.png asset.
   preConfigure = ''
     ./otp_build autoconf
   '' + optionalString exdocSupport ''
-    mkdir -p $out/bin
-    cp ${exdoc}/bin/.ex_doc-wrapped $out/bin/ex_doc
-    sed -i "1 s:^.*$:#!$out/bin/escript:" $out/bin/ex_doc
-    export EX_DOC=$out/bin/ex_doc
-
-    mkdir -p $out/lib/erlang/system/doc/assets
-    cp $src/system/doc/assets/erlang-logo.png $out/lib/erlang/system/doc/assets
+    export EX_DOC=${exdoc}/bin/.ex_doc-wrapped
   '';
 
   configureFlags = [ "--with-ssl=${lib.getOutput "out" opensslPackage}" ]
