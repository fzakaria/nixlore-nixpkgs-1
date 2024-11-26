From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ffms: fix vapoursynth plugin on darwin
Date: Tue, 26 Nov 2024 12:07:18 +0000
Message-ID: <359262.patch.8cf68bd0543a@nixpkgs.nixlore.dev>
In-Reply-To: <359262@nixpkgs.nixlore.dev>
References: <359262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359262/commits/8cf68bd0543aff6a69c434968636d5be642618e5
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/ffms/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ff/ffms/package.nix b/pkgs/by-name/ff/ffms/package.nix
index 7515b06664de..cb089ed18d31 100644
--- a/pkgs/by-name/ff/ffms/package.nix
+++ b/pkgs/by-name/ff/ffms/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
   # https://github.com/FFMS/ffms2#avisynth-and-vapoursynth-plugin
   postInstall = ''
     mkdir $out/lib/vapoursynth
-    ln -s $out/lib/libffms2.so $out/lib/vapoursynth/libffms2.so
+    ln -s $out/lib/libffms2${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/vapoursynth/libffms2${stdenv.hostPlatform.extensions.sharedLibrary}
   '';
 
   meta = with lib; {
