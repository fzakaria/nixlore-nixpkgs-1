From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwt1-shell-color-scripts: fix path for shell completions
Date: Mon, 26 Aug 2024 04:56:28 +0000
Message-ID: <337397.patch.99ac962b7a21@nixpkgs.nixlore.dev>
In-Reply-To: <337397@nixpkgs.nixlore.dev>
References: <337397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337397/commits/99ac962b7a21034c988ca6eaaf1b16f97ccfaa4c
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/dwt1-shell-color-scripts/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/dwt1-shell-color-scripts/default.nix b/pkgs/tools/misc/dwt1-shell-color-scripts/default.nix
index 8b0c96316c97..0843962703fe 100644
--- a/pkgs/tools/misc/dwt1-shell-color-scripts/default.nix
+++ b/pkgs/tools/misc/dwt1-shell-color-scripts/default.nix
@@ -37,9 +37,12 @@ stdenvNoCC.mkDerivation {
   '';
 
   postFixup = ''
-    substituteInPlace $out/bin/colorscript \
-      --replace "/opt/shell-color-scripts/colorscripts" \
-                "$out/share/shell-color-scripts/colorscripts"
+    substituteInPlace \
+      $out/bin/colorscript \
+      $out/share/fish/vendor_completions.d/colorscript.fish \
+      $out/share/zsh/site-functions/_colorscript \
+      --replace-fail "/opt/shell-color-scripts/colorscripts" \
+        "$out/share/shell-color-scripts/colorscripts"
   '';
 
   meta = {
