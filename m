From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins: allow simple overrideAttrs without function
Date: Wed, 18 Jun 2025 17:12:06 +0000
Message-ID: <417913.patch.37fda8bd49f6@nixpkgs.nixlore.dev>
In-Reply-To: <417913@nixpkgs.nixlore.dev>
References: <417913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417913/commits/37fda8bd49f673ab2a87eb19e19f83f3923beb49
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regular `overrideAttrs` also supports passing a plain attribute set.

Before this PR:

```
nix-repl> tmuxPlugins.battery.overrideAttrs { pname = "my-battery"; }
error: attempt to call something which is not a function but a set: {
pname = "my-battery"; }
```

After, it works.
---
 pkgs/misc/tmux-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 8cc8f8200cd5..a9bb41c56b00 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -16,7 +16,7 @@ let
       rtp = "${derivation}/${path}/${rtpFilePath}";
     }
     // {
-      overrideAttrs = f: mkTmuxPlugin (attrs // f attrs);
+      overrideAttrs = f: mkTmuxPlugin (attrs // (if lib.isFunction f then f attrs else f));
     };
 
   mkTmuxPlugin =
