From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] x
Date: Sat, 11 Jan 2025 17:30:54 +0000
Message-ID: <372991.patch.4c63cbcc2e7b@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/4c63cbcc2e7bf8817778d0891bec2afd3920f20b
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 11e9fecd8552..db16370190e6 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -124,10 +124,11 @@ libPath = lib.makeLibraryPath [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib r
     fi
     echo "INFO: sym linking aces to WarThunder for purposes of desktop execution."
     ln -s ${acesx86_64}/bin/acesx86_64 $out/bin/WarThunder
-    touch store_path
-    cp store_path $out/bin/store_path
-    cp store_path $out/${pname}-${version}/store_path
-    ln -sf $out/bin/store_path $out/${pname}-${version}/store_path
+    touch store_path.sh
+    chmod +x store_path.sh
+    cp store_path.sh $out/bin/store_path.sh
+    cp store_path.sh $out/${pname}-${version}/store_path
+    ln -sf $out/bin/store_path.sh $out/${pname}-${version}/store_path.sh
     install -m755 -D launcher "$out/bin/launcher"
     install -m755 -D gaijin_selfupdater "$out/bin"
     install -m755 -D bpreport "$out/bin"
