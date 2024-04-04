From: "paumr" <paum@bdisk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] archi: bugfix - convert hash to SRI
Date: Thu, 04 Apr 2024 16:44:19 +0000
Message-ID: <301595.patch.36bb9527462a@nixpkgs.nixlore.dev>
In-Reply-To: <301595@nixpkgs.nixlore.dev>
References: <301595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301595/commits/36bb9527462a01de273a0a387386c02f7dc7a51e
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/archi/update.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/archi/update.sh b/pkgs/tools/misc/archi/update.sh
index 457afc100db3..07d488637945 100755
--- a/pkgs/tools/misc/archi/update.sh
+++ b/pkgs/tools/misc/archi/update.sh
@@ -18,7 +18,8 @@ for i in \
     "x86_64-linux Archi-Linux64-$latestVersion.tgz"
 do
     set -- $i
-    hash=$(nix-prefetch-url https://www.archimatetool.com/downloads/archi/$latestVersion/$2)
+    prefetch=$(nix-prefetch-url https://www.archimatetool.com/downloads/archi/$latestVersion/$2)
+    hash=$(nix-hash --type sha256 --to-sri $prefetch)
 
     update-source-version archi 0 "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=" --system=$1
     update-source-version archi $latestVersion $hash --system=$1
