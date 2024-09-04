From: "ChaotiCryptidz" <chaoticryptidz@owo.monster>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] inputstream-adaptive: add symlink to libcdm_aarch64_loader.so
Date: Wed, 04 Sep 2024 16:27:54 +0000
Message-ID: <339580.patch.f40bcf1bd28c@nixpkgs.nixlore.dev>
In-Reply-To: <339580@nixpkgs.nixlore.dev>
References: <339580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339580/commits/f40bcf1bd28cf8412c2469e4a8d349def652165a
X-GitHub-Login: chaoticryptidz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/kodi/addons/inputstream-adaptive/default.nix           | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/kodi/addons/inputstream-adaptive/default.nix b/pkgs/applications/video/kodi/addons/inputstream-adaptive/default.nix
index 1a82cd1c19b9..c8f0bd7101a2 100644
--- a/pkgs/applications/video/kodi/addons/inputstream-adaptive/default.nix
+++ b/pkgs/applications/video/kodi/addons/inputstream-adaptive/default.nix
@@ -32,6 +32,7 @@ buildKodiBinaryAddon rec {
 
   extraInstallPhase = let n = namespace; in ''
     ln -s $out/lib/addons/${n}/libssd_wv.so $out/${addonDir}/${n}/libssd_wv.so
+    ln -s $out/lib/addons/${n}/libcdm_aarch64_loader.so $out/${addonDir}/${n}/libcdm_aarch64_loader.so
   '';
 
   meta = with lib; {
