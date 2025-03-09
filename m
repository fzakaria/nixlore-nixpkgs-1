From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xearch: fix build
Date: Sun, 09 Mar 2025 23:30:17 +0000
Message-ID: <388565.patch.721fd0405055@nixpkgs.nixlore.dev>
In-Reply-To: <388565@nixpkgs.nixlore.dev>
References: <388565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388565/commits/721fd040505557d894d81800e2e39657198693df
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xearth/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xe/xearth/package.nix b/pkgs/by-name/xe/xearth/package.nix
index d8b096e65580..080fc275d137 100644
--- a/pkgs/by-name/xe/xearth/package.nix
+++ b/pkgs/by-name/xe/xearth/package.nix
@@ -17,6 +17,10 @@ stdenv.mkDerivation rec {
     sha256 = "bcb1407cc35b3f6dd3606b2c6072273b6a912cbd9ed1ae22fb2d26694541309c";
   };
 
+  postPatch = ''
+    sed -i '48i #include <stdlib.h>' gifout.c
+  '';
+
   nativeBuildInputs = [
     imake
     gccmakedep
