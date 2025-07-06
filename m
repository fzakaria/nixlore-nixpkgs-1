From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] networkminer: fix gtk2 warning
Date: Sun, 06 Jul 2025 08:15:32 +0000
Message-ID: <422877.patch.0641ef277931@nixpkgs.nixlore.dev>
In-Reply-To: <422877@nixpkgs.nixlore.dev>
References: <422877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422877/commits/0641ef27793189e0d8f74704ff7e2c12cc6020fa
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/networkminer/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/networkminer/package.nix b/pkgs/by-name/ne/networkminer/package.nix
index 855dca0ca6c7..fd605c8e7a3b 100644
--- a/pkgs/by-name/ne/networkminer/package.nix
+++ b/pkgs/by-name/ne/networkminer/package.nix
@@ -4,6 +4,7 @@
   fetchzip,
   dos2unix,
   msbuild,
+  gtk2,
   mono,
   dotnetCorePackages,
 }:
@@ -57,7 +58,12 @@ buildDotnetModule rec {
     cp -r NetworkMiner/bin/Release $out/share/NetworkMiner
     makeWrapper ${lib.getExe mono} $out/bin/NetworkMiner \
       --add-flags "$out/share/NetworkMiner/NetworkMiner.exe" \
-      --add-flags "--noupdatecheck"
+      --add-flags "--noupdatecheck" \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          gtk2
+        ]
+      }
 
     install -D NetworkMiner/NetworkMiner.desktop $out/share/applications/NetworkMiner.desktop
     substituteInPlace $out/share/applications/NetworkMiner.desktop \
