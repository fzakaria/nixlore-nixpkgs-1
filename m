From: "Soveu" <marx.tomasz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpcap: Provide libpcap.so.0.8 symlink for compatibility with debian software
Date: Thu, 12 Jun 2025 19:20:33 +0000
Message-ID: <416225.patch.c2ccadc9ce43@nixpkgs.nixlore.dev>
In-Reply-To: <416225@nixpkgs.nixlore.dev>
References: <416225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416225/commits/c2ccadc9ce43c19a28d2408bb9b57d93116c5bf2
X-GitHub-Login: Soveu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudflare-warp/package.nix | 5 -----
 pkgs/by-name/li/libpcap/package.nix         | 1 +
 2 files changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/cl/cloudflare-warp/package.nix b/pkgs/by-name/cl/cloudflare-warp/package.nix
index 436704b8f9f3..dca102a9f912 100644
--- a/pkgs/by-name/cl/cloudflare-warp/package.nix
+++ b/pkgs/by-name/cl/cloudflare-warp/package.nix
@@ -79,17 +79,12 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  autoPatchelfIgnoreMissingDeps = [
-    "libpcap.so.0.8"
-  ];
-
   installPhase = ''
     runHook preInstall
 
     mv usr $out
     mv bin $out
     mv etc $out
-    patchelf --replace-needed libpcap.so.0.8 ${libpcap}/lib/libpcap.so $out/bin/warp-dex
     mv lib/systemd/system $out/lib/systemd/
     substituteInPlace $out/lib/systemd/system/warp-svc.service \
       --replace "ExecStart=" "ExecStart=$out"
diff --git a/pkgs/by-name/li/libpcap/package.nix b/pkgs/by-name/li/libpcap/package.nix
index 72996ff96cef..4ccaad1e8e4d 100644
--- a/pkgs/by-name/li/libpcap/package.nix
+++ b/pkgs/by-name/li/libpcap/package.nix
@@ -61,6 +61,7 @@ stdenv.mkDerivation rec {
     if [ "$dontDisableStatic" -ne "1" ]; then
       rm -f $out/lib/libpcap.a
     fi
+    ln -s $out/lib/libpcap.so $out/lib/libpcap.so.0.8
   '';
 
   enableParallelBuilding = true;
