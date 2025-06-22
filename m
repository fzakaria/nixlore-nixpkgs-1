From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccusage: init at 15.2.0
Date: Sun, 22 Jun 2025 20:40:47 +0000
Message-ID: <418299.c2994438621@nixpkgs.nixlore.dev>
In-Reply-To: <418299@nixpkgs.nixlore.dev>
References: <418299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418299#issuecomment-2994438621
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eleloi can you try `nix-build -A ccusage` with this patch and tell me what hash it spits out in the error for you?

If you have a cached copy with the old hash, you might be skipping the re-download...  If the hash is different than `sha256-mgJCMs6pfWHB1zsXOyj/KlgRUMkqRV6GXgJSK9o8/X4=`, that would confirm a local cache hit in your /nix/store.

```
diff --git a/pkgs/by-name/cc/ccusage/package.nix b/pkgs/by-name/cc/ccusage/package.nix
index c354ce886..01c4ca32f 100644
--- a/pkgs/by-name/cc/ccusage/package.nix
+++ b/pkgs/by-name/cc/ccusage/package.nix
@@ -41,7 +41,7 @@ let
     fixupPhase = ''
       find $out -name "*.sh" -delete
     '';
-    outputHash = "sha256-mgJCMs6pfWHB1zsXOyj/KlgRUMkqRV6GXgJSK9o8/X4=";
+    outputHash = "";
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   });
```

EDIT: nevermind...  I now get `sha256-mgJCMs6pfWHB1zsXOyj/KlgRUMkqRV6GXgJSK9o8/X4=` after trying again (with the above patch + nix-build -A)... 
However I didn't see the build output before when I was running from `nix-review pr` ... so that's weird...
