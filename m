From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] godot: don't run dotnet fetch-deps script twice
Date: Tue, 11 Mar 2025 14:37:48 +0000
Message-ID: <388989.patch.09d7af294112@nixpkgs.nixlore.dev>
In-Reply-To: <388989@nixpkgs.nixlore.dev>
References: <388989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388989/commits/09d7af29411274a3ac007238c41e0247ddf7b031
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/Mic92/nix-update/pull/324
---
 pkgs/development/tools/godot/update.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/godot/update.sh b/pkgs/development/tools/godot/update.sh
index 56d326f99d74..25d396e78119 100755
--- a/pkgs/development/tools/godot/update.sh
+++ b/pkgs/development/tools/godot/update.sh
@@ -9,7 +9,8 @@ attr=$UPDATE_NIX_ATTR_PATH
 prev_version=$UPDATE_NIX_OLD_VERSION
 nix-update "$attr" \
     --version-regex "($versionPrefix\\b.*-stable)" \
-    --override-filename "$2"
+    --override-filename "$2" \
+    --src-only
 [[ $(nix eval --raw -f. "$attr".version) != "$prev_version" ]] || exit 0
 
 "$(nix build --impure --expr "((import ./. {}).$attr.override { withMono = true; }).fetch-deps" --print-out-paths --no-link)"
