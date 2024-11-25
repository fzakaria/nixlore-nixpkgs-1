From: "Carlo Cabrera" <github@carlo.cab>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostscript: fix install names on Darwin
Date: Mon, 25 Nov 2024 15:10:25 +0000
Message-ID: <359025.patch.29bbd1bc8102@nixpkgs.nixlore.dev>
In-Reply-To: <359025@nixpkgs.nixlore.dev>
References: <359025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359025/commits/29bbd1bc81024237b9f9b8be59e1d1b6bb75fc07
X-GitHub-Login: carlocab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Port of #358079.

This should avoid the need to mess around with `install_name_tool`
entirely. This mirrors what is done by Homebrew[^1] and MacPorts[^2].

[^1]: https://github.com/Homebrew/homebrew-core/blob/5ca4f8ce766c69d49321fb7da1d297b8232f40cf/Formula/g/ghostscript.rb#L76
[^2]: https://github.com/macports/macports-ports/blob/d8a05520fa6a81fa5b0365068590aff184976b69/print/ghostscript/Portfile#L114
---
 pkgs/by-name/gh/ghostscript/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gh/ghostscript/package.nix b/pkgs/by-name/gh/ghostscript/package.nix
index c9557858a161..0efe826ee462 100644
--- a/pkgs/by-name/gh/ghostscript/package.nix
+++ b/pkgs/by-name/gh/ghostscript/package.nix
@@ -106,6 +106,8 @@ stdenv.mkDerivation rec {
     sed "s@^ZLIBDIR=.*@ZLIBDIR=${zlib.dev}/include@" -i configure.ac
 
     autoconf
+  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export DARWIN_LDFLAGS_SO_PREFIX=$out/lib/
   '';
 
   configureFlags = [
@@ -140,14 +142,6 @@ stdenv.mkDerivation rec {
     ln -s "$fonts/share/fonts" "$out/share/ghostscript/fonts"
   '';
 
-  # dynamic library name only contains major version number, eg. '10'
-  dylib_version = lib.versions.major version;
-  preFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    for file in $out/bin/{gs,gsc,gsx}; do
-      install_name_tool -change libgs.$dylib_version.dylib $out/lib/libgs.$dylib_version.dylib $file
-    done
-  '';
-
   # validate dynamic linkage
   doInstallCheck = true;
   installCheckPhase = ''
