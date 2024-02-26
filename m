From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libtiff: don't propagate unnecessary build inputs
Date: Mon, 26 Feb 2024 20:27:09 +0000
Message-ID: <291657.patch.9de4abd3ec86@nixpkgs.nixlore.dev>
In-Reply-To: <291657@nixpkgs.nixlore.dev>
References: <291657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291657/commits/9de4abd3ec86b31c94db78db04abffa03e5b7130
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libtiff/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
index af9e10a6b8f5..08287b251bae 100644
--- a/pkgs/development/libraries/libtiff/default.nix
+++ b/pkgs/development/libraries/libtiff/default.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ autoreconfHook pkg-config sphinx ];
 
   # TODO: opengl support (bogus configure detection)
-  propagatedBuildInputs = [
+  buildInputs = [
     libdeflate
     libjpeg
     xz
