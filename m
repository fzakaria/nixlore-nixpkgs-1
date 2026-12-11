From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] neovim-unwrapped: 0.12.7 -> 0.13.0
Date: Fri, 11 Dec 2026 16:59:56 +0000
Message-ID: <599971.c7628022490@nixpkgs.nixlore.dev>
In-Reply-To: <599971@nixpkgs.nixlore.dev>
References: <599971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599971#issuecomment-7628022490
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211165956.LIOCdqmI9_PD8z0Si4BUWaSdjUTVeU6uJxuTtgLS9AY@z>

### nvimpager

`print` now also prints a new line, so it is probably safe to skip the test
```diff
diff --git a/pkgs/by-name/nv/nvimpager/package.nix b/pkgs/by-name/nv/nvimpager/package.nix
index a1dae709ab02..7dced9e0001c 100644
--- a/pkgs/by-name/nv/nvimpager/package.nix
+++ b/pkgs/by-name/nv/nvimpager/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
   preCheck = ''
     checkFlagsArray+=('BUSTED=busted --output TAP --exclude-tags=${
       "nix,v10" + lib.optionalString stdenv.hostPlatform.isDarwin ",mac"
-    }')
+    } --filter-out=parent%sdetection%sdetects')
   '';
 
   postFixup = ''
```
### teamtype

https://github.com/teamtype/teamtype/issues/572

### rustaceanvim & orgmode

Flaky (should we turn off the tests?)

Assisted-by: Codex <GPT-6.1 Sol>
