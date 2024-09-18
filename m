From: "abysssol" <abysssol@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ollama: reformat bash where patches are applied
Date: Wed, 18 Sep 2024 00:29:03 +0000
Message-ID: <342685.patch.d43a6262139b@nixpkgs.nixlore.dev>
In-Reply-To: <342685@nixpkgs.nixlore.dev>
References: <342685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342685/commits/d43a6262139b6342ebf2cb6fe2819037613bc329
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 694202d7f78e..0bd1defc3b72 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -161,8 +161,10 @@ goBuild {
     # replace inaccurate version number with actual release version
     substituteInPlace version/version.go --replace-fail 0.0.0 '${version}'
 
-    # apply llama.cpp patches
-    for cur in llm/patches/*; do patch -p1 -d llm/llama.cpp < $cur; done
+    # apply ollama's patches to `llama.cpp` submodule
+    for diff in llm/patches/*; do
+      patch -p1 -d llm/llama.cpp < $diff
+    done
   '';
 
   overrideModAttrs = (
