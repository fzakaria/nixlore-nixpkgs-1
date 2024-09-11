From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins: update on 2024-09-11
Date: Wed, 11 Sep 2024 15:47:41 +0000
Message-ID: <341146.c2344039918@nixpkgs.nixlore.dev>
In-Reply-To: <341146@nixpkgs.nixlore.dev>
References: <341146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341146#issuecomment-2344039918
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extremely strange, this patch fixes it for me

```patch
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 358560cfc771..a22d590ebb5e 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -560,7 +560,7 @@ in
       export LUA_PATH="./lua/?.lua;./lua/?/init.lua;$LUA_PATH"
       nvim --headless -i NONE \
         --cmd "set rtp+=${vimPlugins.plenary-nvim}" \
-        -c "PlenaryBustedDirectory tests/ {}"
+        -c "PlenaryBustedDirectory tests/ {sequential = true}"
 
       runHook postCheck
       '';
```

Could you try it on darwin (don't forget to comment out `doCheck` line as well)?
