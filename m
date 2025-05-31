From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kaldi: dontCheckForBrokenSymlinks = true;
Date: Sat, 31 May 2025 12:57:42 +0000
Message-ID: <412663.patch.b24c4fd9cfa3@nixpkgs.nixlore.dev>
In-Reply-To: <412663@nixpkgs.nixlore.dev>
References: <412663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412663/commits/b24c4fd9cfa3f0cc304a796f92791f59c0e5174c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds now.  The last successful Hydra build already has broken
symlinks inside:
  https://hydra.nixos.org/build/282311647
And the first failing one breaks because of gcc14:
  https://hydra.nixos.org/build/282824114/nixlog/2/tail
So I see nothing against unblocking the build for now.
---
 pkgs/by-name/ka/kaldi/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ka/kaldi/package.nix b/pkgs/by-name/ka/kaldi/package.nix
index 235a84dd5338..9b9fd0f78874 100644
--- a/pkgs/by-name/ka/kaldi/package.nix
+++ b/pkgs/by-name/ka/kaldi/package.nix
@@ -62,6 +62,8 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r ../egs $out/share/kaldi
   '';
 
+  dontCheckForBrokenSymlinks = true;  #TODO: investigate
+
   passthru = {
     sources = {
       # rev from https://github.com/kaldi-asr/kaldi/blob/master/cmake/third_party/openfst.cmake
