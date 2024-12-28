From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xar: fix build on GCC14
Date: Sat, 28 Dec 2024 20:43:56 +0000
Message-ID: <368920.patch.cedcbe01b570@nixpkgs.nixlore.dev>
In-Reply-To: <368920@nixpkgs.nixlore.dev>
References: <368920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368920/commits/cedcbe01b570f007db5d9ea21d11f2848f3057ae
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xar/package.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xa/xar/package.nix b/pkgs/by-name/xa/xar/package.nix
index 46eb43c0099b..801dcd2cc3da 100644
--- a/pkgs/by-name/xa/xar/package.nix
+++ b/pkgs/by-name/xa/xar/package.nix
@@ -68,11 +68,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ autoreconfHook ];
 
-  # For some reason libxml2 package headers are in subdirectory and thus aren’t
-  # picked up by stdenv’s C compiler wrapper (see ccWrapper_addCVars). This
-  # doesn’t really belong here and either should be part of libxml2 package or
-  # libxml2 in Nixpkgs can just fix their header paths.
-  env.NIX_CFLAGS_COMPILE = "-isystem ${libxml2.dev}/include/libxml2";
+  env.NIX_CFLAGS_COMPILE = toString (
+    [
+      # For some reason libxml2 package headers are in subdirectory and thus aren’t
+      # picked up by stdenv’s C compiler wrapper (see ccWrapper_addCVars). This
+      # doesn’t really belong here and either should be part of libxml2 package or
+      # libxml2 in Nixpkgs can just fix their header paths.
+      "-isystem ${libxml2.dev}/include/libxml2"
+    ]
+    ++ lib.optionals stdenv.cc.isGNU [
+      # fix build on GCC 14
+      "-Wno-error=implicit-function-declaration"
+      "-Wno-error=incompatible-pointer-types"
+    ]
+  );
 
   buildInputs =
     [
