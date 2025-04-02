From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nethack: automatically recover from crashes, pass arguments to game
Date: Wed, 02 Apr 2025 20:22:47 +0000
Message-ID: <395586.patch.76a1e5dea8ef@nixpkgs.nixlore.dev>
In-Reply-To: <395586@nixpkgs.nixlore.dev>
References: <395586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395586/commits/76a1e5dea8ef0106eb65f1aeb32a82e353ec74d6
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/nethack/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/nethack/default.nix b/pkgs/games/nethack/default.nix
index c9f804c43e15..3b26417034a7 100644
--- a/pkgs/games/nethack/default.nix
+++ b/pkgs/games/nethack/default.nix
@@ -193,7 +193,12 @@ stdenv.mkDerivation rec {
     for i in $out/games/lib/nethackdir/*; do
       ln -s \$i \$(basename \$i)
     done
-    $out/games/nethack
+    set +e
+    $out/games/nethack "\$@"
+    if [[ \$? -gt 128 ]]; then
+      echo "nethack exited abnormally, attempting to recover save file..."
+      ./recover -d . ?lock.0
+    fi
     EOF
     chmod +x $out/bin/nethack
     ${lib.optionalString x11Mode "mv $out/bin/nethack $out/bin/nethack-x11"}
