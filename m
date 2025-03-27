From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warp-terminal: Doesn't work on Wayland (defaults back to XWayland)
Date: Thu, 27 Mar 2025 17:36:08 +0000
Message-ID: <393675.c2758916323@nixpkgs.nixlore.dev>
In-Reply-To: <393675@nixpkgs.nixlore.dev>
References: <393675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393675#issuecomment-2758916323
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just overrode that flag (and switched to the new config), but it did not change the behavior.

```patch
diff --git a/users/self/default.nix b/users/self/default.nix
index ca4fcb4..2086b83 100644
--- a/users/self/default.nix
+++ b/users/self/default.nix
@@ -56,7 +56,7 @@ printf '\eP$f{"hook": "SourcedRcFileForWarp", "value": { "shell": "bash" }}\x9c'
     pkgs.prismlauncher
 
     #misc utilities
-    pkgs.warp-terminal
+    (pkgs.warp-terminal.overrideAttrs{waylandSupport=true;})
     pkgs.git-crypt
     pkgs.patchelf

```
