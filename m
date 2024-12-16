From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zathura: 0.5.8 -> 0.5.11
Date: Mon, 16 Dec 2024 22:30:30 +0000
Message-ID: <365255.c2546991990@nixpkgs.nixlore.dev>
In-Reply-To: <365255@nixpkgs.nixlore.dev>
References: <365255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365255#issuecomment-2546991990
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should https://github.com/NixOS/nixpkgs/issues/360374 be addressed as well? Something along the lines of should do the trick:

```patch
diff --git a/pkgs/applications/misc/zathura/wrapper.nix b/pkgs/applications/misc/zathura/wrapper.nix
index 50e73a1f0a21..fc22a41c58f5 100644
--- a/pkgs/applications/misc/zathura/wrapper.nix
+++ b/pkgs/applications/misc/zathura/wrapper.nix
@@ -37,9 +37,14 @@ symlinkJoin {
       fishCompletion = "share/fish/vendor_completions.d/zathura.fish";
     in
     ''
-      makeWrapper ${zathura_core.bin}/bin/zathura $out/bin/zathura \
-        --prefix PATH ":" "${lib.makeBinPath [ file ]}" \
-        --prefix ZATHURA_PLUGINS_PATH : "$out/lib/zathura"
+      wrapZathuraExecutable() {
+        makeWrapper ${zathura_core.bin}/bin/"$1" $out/bin/"$1" \
+          --prefix PATH ":" "${lib.makeBinPath [ file ]}" \
+          --prefix ZATHURA_PLUGINS_PATH : "$out/lib/zathura"
+      }
+
+      wrapZathuraExecutable zathura
+      wrapZathuraExecutable zathura-sandbox
 
       # zathura fish completion references the zathura_core derivation to
       # check for supported plugins which live in the wrapper derivation,
```
