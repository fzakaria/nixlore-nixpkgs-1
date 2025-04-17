From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_classic: 2.32.2 -> 2.32.4
Date: Thu, 17 Apr 2025 18:50:50 +0000
Message-ID: <398067.c2813772801@nixpkgs.nixlore.dev>
In-Reply-To: <398067@nixpkgs.nixlore.dev>
References: <398067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398067#issuecomment-2813772801
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't need to go to staging anymore.

Good point. Switched to `master`.

> Also, CI complains about your formatting, please fix.

Looking at the failure I thing the failure is unrelated to `SDL2_classic` changes but is related to something called `playwright`:

```diff
--- a/pkgs/development/web/playwright/webkit.nix
+++ b/pkgs/development/web/playwright/webkit.nix
@@ -80,7 +80,7 @@ let
         hash = "sha256-ME/mkaHhFeHajTbc7zhg9vtf/8XgkgSRu9I/mlQXnds=";
       };
       postPatch = "";
-      patches = [];
+      patches = [ ];
     }
   );
```

Rebased against a newer merge base hoping it was fixed since.
