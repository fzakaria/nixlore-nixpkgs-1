From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/by-name/md/mdk3-master/package.nix
Date: Sat, 23 Mar 2024 22:13:53 +0000
Message-ID: <298469.patch.f8d95aeede59@nixpkgs.nixlore.dev>
In-Reply-To: <298469@nixpkgs.nixlore.dev>
References: <298469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298469/commits/f8d95aeede59d941f3c3960f12355046973ddf5d
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Peder Bergebakken Sundt <pbsds@hotmail.com>
---
 pkgs/by-name/md/mdk3-master/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/md/mdk3-master/package.nix b/pkgs/by-name/md/mdk3-master/package.nix
index 7d8a3f6e479b..cf8758e93802 100644
--- a/pkgs/by-name/md/mdk3-master/package.nix
+++ b/pkgs/by-name/md/mdk3-master/package.nix
@@ -18,9 +18,11 @@ stdenv.mkDerivation rec {
   runtimeDependencies = [ wirelesstools ];
 
   installPhase = ''
+    runHook preInstall
     make -C osdep install
     mkdir -p $out/bin
     install -D -m 0755 mdk3 $out/bin/
+    runHook postInstall
   '';
 
   meta = with lib; {
