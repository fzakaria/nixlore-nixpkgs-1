From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unbound: fix cross
Date: Wed, 25 Dec 2024 18:13:41 +0000
Message-ID: <368168.patch.eef61ff2d9c6@nixpkgs.nixlore.dev>
In-Reply-To: <368168@nixpkgs.nixlore.dev>
References: <368168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368168/commits/eef61ff2d9c62f7c975334a85f5410ba29e0110d
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since c011c36c003c801a21d60d884128c87710a00c02 unbound is built directly from
git checkout. This does not contain flex/bison generated files, so we need both
of those in order when cross-compiling. Moving bison from `nativeCheckInputs` to
`nativeBuildInputs` fixes this problem for cross. For native builds that would have
surfaced with `doCheck = false`.
---
 pkgs/by-name/un/unbound/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unbound/package.nix b/pkgs/by-name/un/unbound/package.nix
index f91012fbe915..e5d8e63d63e7 100644
--- a/pkgs/by-name/un/unbound/package.nix
+++ b/pkgs/by-name/un/unbound/package.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs =
     lib.optionals withMakeWrapper [ makeWrapper ]
     ++ lib.optionals withDNSTAP [ protobufc ]
-    ++ [ pkg-config flex ]
+    ++ [ pkg-config flex bison ]
     ++ lib.optionals withPythonModule [ swig ];
 
   buildInputs = [ openssl nettle expat libevent ]
@@ -121,8 +121,6 @@ stdenv.mkDerivation (finalAttrs: {
     sed -E '/CONFCMDLINE/ s;${storeDir}/[a-z0-9]{32}-;${storeDir}/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-;g' -i config.h
   '';
 
-  nativeCheckInputs = [ bison ];
-
   doCheck = true;
 
   postPatch = lib.optionalString withPythonModule ''
