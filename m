From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs-flake: pass full flake to registry if possible
Date: Sun, 09 Mar 2025 16:04:22 +0000
Message-ID: <388090.c2708933615@nixpkgs.nixlore.dev>
In-Reply-To: <388090@nixpkgs.nixlore.dev>
References: <388090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388090#issuecomment-2708933615
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably is fine, though i have some questions about whether that last modified timestamp is consistently well behaved in all instances. or the rev for that matter (due to the dirty vs not thing).

I think a guard against this would be better put in the `flake` option itself rather than in our declaration or option. Maybe a change like this?

```diff
diff --git a/nixos/modules/config/nix-flakes.nix b/nixos/modules/config/nix-flakes.nix
index 69388e791154..bb08b22b14a9 100644
--- a/nixos/modules/config/nix-flakes.nix
+++ b/nixos/modules/config/nix-flakes.nix
@@ -86,7 +86,7 @@ in
                       type = "path";
                       path = config.flake.outPath;
                     }
-                    // filterAttrs (n: _: n == "lastModified" || n == "rev" || n == "narHash") config.flake
+                    // filterAttrs (n: _: n == "narHash") config.flake
                   )
                 );
               };
```

Might be best left to a different PR though, as IMO instability in these attributes is moreso an issue with this interface including them rather than what's being passed here
