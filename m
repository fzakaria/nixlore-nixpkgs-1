From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-worktree-switcher: init at 0.2.4
Date: Wed, 13 Nov 2024 17:07:00 +0000
Message-ID: <355484.c2474232612@nixpkgs.nixlore.dev>
In-Reply-To: <355484@nixpkgs.nixlore.dev>
References: <355484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355484#issuecomment-2474232612
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just added this package and module to my NixOS config. I had to make a modification to the module though:

```diff
diff --git a/modules/nixos/git-worktree-switcher.nix b/modules/nixos/git-worktree-switcher.nix
index f1462ab..490c3a2 100644
--- a/modules/nixos/git-worktree-switcher.nix
+++ b/modules/nixos/git-worktree-switcher.nix
@@ -2,6 +2,7 @@
   config,
   pkgs,
   lib,
+  ...
 }:
 
 let
```

or I'd get

```nix
       error: function 'anonymous lambda' called with unexpected argument 'outputs'
       at /nix/store/qc8rd1yhqd06yjfcnpigkfpnfgmyz2dy-source/modules/nixos/git-worktree-switcher.nix:1:1:
            1| {
             | ^
            2|   config,
```

So it seems like the missing `...` creates an issue with flakes.

---

Is the no `...` requirement only for packages or for modules too? (I understood from the docs to avoid it if possible)

I'll be looking through other modules and adding it back if I see `...` being commonly used.
