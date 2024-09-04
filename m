From: "ChaotiCryptidz" <chaoticryptidz@owo.monster>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] inputstream-adaptive: remove symlink for libssd_wv.so
Date: Wed, 04 Sep 2024 16:27:55 +0000
Message-ID: <339580.patch.7acf6b2e9bfb@nixpkgs.nixlore.dev>
In-Reply-To: <339580@nixpkgs.nixlore.dev>
References: <339580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339580/commits/7acf6b2e9bfbe69b730fd708792f132d8d16ee2a
X-GitHub-Login: chaoticryptidz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/kodi/addons/inputstream-adaptive/default.nix           | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/video/kodi/addons/inputstream-adaptive/default.nix b/pkgs/applications/video/kodi/addons/inputstream-adaptive/default.nix
index c8f0bd7101a2..6d0643294a04 100644
--- a/pkgs/applications/video/kodi/addons/inputstream-adaptive/default.nix
+++ b/pkgs/applications/video/kodi/addons/inputstream-adaptive/default.nix
@@ -31,7 +31,6 @@ buildKodiBinaryAddon rec {
   extraRuntimeDependencies = [ glib nspr nss stdenv.cc.cc.lib ];
 
   extraInstallPhase = let n = namespace; in ''
-    ln -s $out/lib/addons/${n}/libssd_wv.so $out/${addonDir}/${n}/libssd_wv.so
     ln -s $out/lib/addons/${n}/libcdm_aarch64_loader.so $out/${addonDir}/${n}/libcdm_aarch64_loader.so
   '';
 
