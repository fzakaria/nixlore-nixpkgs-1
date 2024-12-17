From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rabbitmq-c: remove unused inputs, split outputs
Date: Tue, 17 Dec 2024 09:16:52 +0000
Message-ID: <365838.patch.4bf5aed68fce@nixpkgs.nixlore.dev>
In-Reply-To: <365838@nixpkgs.nixlore.dev>
References: <365838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365838/commits/4bf5aed68fce791ebb3fa5191012429818bc76d1
X-GitHub-Login: mergify
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Move to finalAttrs pattern
* Add pkgConfigModules
---
 pkgs/by-name/ra/rabbitmq-c/package.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ra/rabbitmq-c/package.nix b/pkgs/by-name/ra/rabbitmq-c/package.nix
index c8db41ed2c1f..925653d66f82 100644
--- a/pkgs/by-name/ra/rabbitmq-c/package.nix
+++ b/pkgs/by-name/ra/rabbitmq-c/package.nix
@@ -4,32 +4,37 @@
   fetchFromGitHub,
   cmake,
   openssl,
-  popt,
-  xmlto,
+  testers,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "rabbitmq-c";
   version = "0.15.0";
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   src = fetchFromGitHub {
     owner = "alanxz";
     repo = "rabbitmq-c";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-uOI+YV9aV/LGlSxr75sSii5jQ005smCVe14QAGNpKY8=";
   };
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    openssl
-    popt
-    xmlto
-  ];
+  buildInputs = [ openssl ];
 
   meta = with lib; {
     description = "RabbitMQ C AMQP client library";
     homepage = "https://github.com/alanxz/rabbitmq-c";
     license = licenses.mit;
     platforms = platforms.unix;
+    pkgConfigModules = [ "librabbitmq" ];
+  };
+
+  passthru = {
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
-}
+})
