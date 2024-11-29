From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Fri, 29 Nov 2024 03:52:37 +0000
Message-ID: <352277.c2507045026@nixpkgs.nixlore.dev>
In-Reply-To: <352277@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#issuecomment-2507045026
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only one plugin fails on all four platforms!

```diff
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 1603ccaf1895..b840b1b83242 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3341,6 +3341,8 @@ in
     postPatch = ''
       substituteInPlace lua/tsc/utils.lua --replace '@tsc@' ${typescript}/bin/tsc
     '';
+
+    nvimSkipModule = "tsc.better-messages-test";
   };
 
   trouble-nvim = super.trouble-nvim.overrideAttrs {
```

I think we can merge it
