From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fortune-kind: fix FORTUNE_DIR wrapping
Date: Sat, 26 Apr 2025 20:51:05 +0000
Message-ID: <402130.patch.fa3cb59ef78e@nixpkgs.nixlore.dev>
In-Reply-To: <402130@nixpkgs.nixlore.dev>
References: <402130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402130/commits/fa3cb59ef78e8f347303644f860c7d76dba196b0
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FORTUNE_DIR supports only one folder.
I chose --set-default to allow for overriding
https://github.com/cafkafk/fortune-kind/issues/88#issuecomment-2817625295
---
 pkgs/by-name/fo/fortune-kind/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/fortune-kind/package.nix b/pkgs/by-name/fo/fortune-kind/package.nix
index 1469d6233642..412ce4f177fe 100644
--- a/pkgs/by-name/fo/fortune-kind/package.nix
+++ b/pkgs/by-name/fo/fortune-kind/package.nix
@@ -54,7 +54,7 @@ rustPlatform.buildRustPackage rec {
   postInstall =
     ''
       wrapProgram $out/bin/fortune-kind \
-        --prefix FORTUNE_DIR : "$out/fortunes"
+        --set-default FORTUNE_DIR "$out/fortunes"
     ''
     + lib.optionalString fortuneAlias ''
       ln -s fortune-kind $out/bin/fortune
