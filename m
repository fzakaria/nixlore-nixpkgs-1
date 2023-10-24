From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hspell: remove build perl from runtime closure
Date: Tue, 24 Oct 2023 16:38:28 +0000
Message-ID: <263182.patch.a9ce6eb94b94@nixpkgs.nixlore.dev>
In-Reply-To: <263182@nixpkgs.nixlore.dev>
References: <263182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263182/commits/a9ce6eb94b94bf8bb3983ca2875bdbe2ffbfeaad
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the build perl (and zlib) are still needed during the build phase,
but now the host perl is correctly used at runtime.
---
 pkgs/development/libraries/hspell/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/hspell/default.nix b/pkgs/development/libraries/hspell/default.nix
index 4d35bb34b91d..cead584b83ea 100644
--- a/pkgs/development/libraries/hspell/default.nix
+++ b/pkgs/development/libraries/hspell/default.nix
@@ -27,8 +27,13 @@ stdenv.mkDerivation rec {
     substituteInPlace Makefile --replace "ranlib" "${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ranlib"
     substituteInPlace Makefile --replace "STRIP=strip" "STRIP=${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}strip"
   '';
+  postInstall = ''
+    patchShebangs --update $out/bin/multispell
+  '';
   nativeBuildInputs = [ perl zlib ];
-#  buildInputs = [ zlib ];
+  buildInputs = [ perl ];
+
+  strictDeps = true;
 
   meta = with lib; {
     description = "Hebrew spell checker";
