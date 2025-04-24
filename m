From: "Caleb Norton" <n0603919@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mqtt-explorer: fix macos architecture specific build
Date: Thu, 24 Apr 2025 04:59:24 +0000
Message-ID: <401324.patch.684ae3f7d0cd@nixpkgs.nixlore.dev>
In-Reply-To: <401324@nixpkgs.nixlore.dev>
References: <401324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401324/commits/684ae3f7d0cdc067b09e22a0bf7b1306e2a67990
X-GitHub-Login: gigamonster256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mq/mqtt-explorer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mq/mqtt-explorer/package.nix b/pkgs/by-name/mq/mqtt-explorer/package.nix
index 0d8e05f9b4b0..75ff2b1b798a 100644
--- a/pkgs/by-name/mq/mqtt-explorer/package.nix
+++ b/pkgs/by-name/mq/mqtt-explorer/package.nix
@@ -130,7 +130,7 @@ stdenv.mkDerivation rec {
 
     ${lib.optionalString stdenv.hostPlatform.isDarwin ''
       mkdir -p $out/{Applications,bin}
-      mv "build/mac/MQTT Explorer.app" $out/Applications
+      mv build/mac*/MQTT\ Explorer.app $out/Applications
 
       makeWrapper "$out/Applications/MQTT Explorer.app/Contents/MacOS/MQTT Explorer" \
         $out/bin/mqtt-explorer
