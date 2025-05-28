From: "pacaroha" <187338595+pacaroha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tflint: add version metadata to tflint.withPlugins
Date: Wed, 28 May 2025 17:12:26 +0000
Message-ID: <411805.patch.e0df176a92f1@nixpkgs.nixlore.dev>
In-Reply-To: <411805@nixpkgs.nixlore.dev>
References: <411805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411805/commits/e0df176a92f1a2bf439d10610cf4b1f3e45578f5
X-GitHub-Login: pacaroha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tf/tflint/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tf/tflint/package.nix b/pkgs/by-name/tf/tflint/package.nix
index 5f586cac6606..91451a5f3a35 100644
--- a/pkgs/by-name/tf/tflint/package.nix
+++ b/pkgs/by-name/tf/tflint/package.nix
@@ -43,9 +43,10 @@ buildGoModule {
         paths = [ actualPlugins ];
       };
     in
-    runCommand "tflint-with-plugins"
+    runCommand "tflint-with-plugins-${version}"
       {
         nativeBuildInputs = [ makeWrapper ];
+        inherit version;
       }
       ''
         makeWrapper ${tflint}/bin/tflint $out/bin/tflint \
