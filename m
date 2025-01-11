From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] s
Date: Sat, 11 Jan 2025 17:30:49 +0000
Message-ID: <372991.patch.62a2e3ebc978@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/62a2e3ebc978d5c6b37117d4a822ac1cf53ab01f
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 2a0cc7bfafc3..4df687da3b23 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -122,6 +122,8 @@ libPath = lib.makeLibraryPath [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib r
     else
       echo "INFO: desktop file installed."
     fi
+    echo "INFO: sym linking aces to WarThunder for purposes of desktop execution."
+    ln -s ${acesx86_64}/bin/acesx86_64 $out/bin/WarThunder
   runHook postInstall
   '';
 
