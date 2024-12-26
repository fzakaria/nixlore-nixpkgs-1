From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nas: fix build with gcc14
Date: Thu, 26 Dec 2024 13:34:31 +0000
Message-ID: <368331.patch.6f451c54ff89@nixpkgs.nixlore.dev>
In-Reply-To: <368331@nixpkgs.nixlore.dev>
References: <368331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368331/commits/6f451c54ff8930b4b3c91b4fb6adab3bb0aac170
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nas/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/na/nas/package.nix b/pkgs/by-name/na/nas/package.nix
index 30e359960fae..ff2ce23c8bc0 100644
--- a/pkgs/by-name/na/nas/package.nix
+++ b/pkgs/by-name/na/nas/package.nix
@@ -45,6 +45,12 @@ stdenv.mkDerivation (finalAttrs: {
     "World"
   ];
 
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=implicit-function-declaration"
+    "-Wno-error=implicit-int"
+    "-Wno-error=incompatible-pointer-types"
+  ];
+
   installFlags = [
     "LDLIBS=-lfl"
     "DESTDIR=${placeholder "out"}"
