From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: fix shell completions when cross compiling
Date: Sat, 09 Dec 2023 10:15:40 +0000
Message-ID: <271072.c1848362027@nixpkgs.nixlore.dev>
In-Reply-To: <271072@nixpkgs.nixlore.dev>
References: <271072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271072#issuecomment-1848362027
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change in here looks good, however I spotted another issue: the installCheckPhase will never be run on cross builds (that's hard-wired in `mkDerivation` as I learned now and I'll open an issue for that).

I'm not keen on skipping a basic functionality test just because of some shortcomings in the current stdenv. A possible workaround which forces the face to be executed is
``` diff
diff --git a/pkgs/tools/text/ripgrep/default.nix b/pkgs/tools/text/ripgrep/default.nix
index 8aa91640fd1f..b16b350757e4 100644
--- a/pkgs/tools/text/ripgrep/default.nix
+++ b/pkgs/tools/text/ripgrep/default.nix
@@ -42,7 +42,10 @@ in rustPlatform.buildRustPackage rec {
       --zsh <(${rg} --generate complete-zsh)
   '';
 
-  doInstallCheck = canRunRg;
+  postInstall = ''
+    export doInstallCheck=${toString canRunRg}
+  '';
+
   installCheckPhase = ''
     file="$(mktemp)"
     echo "abc\nbcd\ncde" > "$file"
```
Opinions?
cc @zowoq @globin @SuperSandro2000
