From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] unbound: bison is required when cross-compiling
Date: Sat, 04 Jan 2025 18:19:33 +0000
Message-ID: <370926.patch.057f17db15dd@nixpkgs.nixlore.dev>
In-Reply-To: <370926@nixpkgs.nixlore.dev>
References: <370926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370926/commits/057f17db15ddcc3304c517e92b9527aadfbbaba8
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6e40f855105b0c458eeef2d64db6d21ae7fc2ccf)
---
 pkgs/by-name/un/unbound/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/un/unbound/package.nix b/pkgs/by-name/un/unbound/package.nix
index a6afe5399be4..963ed960da37 100644
--- a/pkgs/by-name/un/unbound/package.nix
+++ b/pkgs/by-name/un/unbound/package.nix
@@ -64,10 +64,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [ "out" "lib" "man" ]; # "dev" would only split ~20 kB
 
-  nativeBuildInputs =
-    lib.optionals withMakeWrapper [ makeWrapper ]
+  nativeBuildInputs = [ bison flex pkg-config ]
+    ++ lib.optionals withMakeWrapper [ makeWrapper ]
     ++ lib.optionals withDNSTAP [ protobufc ]
-    ++ [ pkg-config flex ]
     ++ lib.optionals withPythonModule [ swig ];
 
   buildInputs = [ openssl nettle expat libevent ]
@@ -121,8 +120,6 @@ stdenv.mkDerivation (finalAttrs: {
     sed -E '/CONFCMDLINE/ s;${storeDir}/[a-z0-9]{32}-;${storeDir}/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-;g' -i config.h
   '';
 
-  nativeCheckInputs = [ bison ];
-
   doCheck = true;
 
   postPatch = lib.optionalString withPythonModule ''
