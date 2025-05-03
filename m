From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avalanchego: focus updateScript on stable releases
Date: Sat, 03 May 2025 05:06:29 +0000
Message-ID: <403815.patch.4584737d8a14@nixpkgs.nixlore.dev>
In-Reply-To: <403815@nixpkgs.nixlore.dev>
References: <403815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403815/commits/4584737d8a14305cbd33c374d58586d321c3e2ad
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avalanchego/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/av/avalanchego/package.nix b/pkgs/by-name/av/avalanchego/package.nix
index 0a29341d66f8..7e83b127f7c2 100644
--- a/pkgs/by-name/av/avalanchego/package.nix
+++ b/pkgs/by-name/av/avalanchego/package.nix
@@ -34,7 +34,9 @@ buildGoModule rec {
     mv $out/bin/{main,${pname}}
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=v([\\d.]+)$" ];
+  };
 
   meta = {
     description = "Go implementation of an Avalanche node";
