From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: fix determination for cross-compiled nixos system
Date: Fri, 01 Mar 2024 16:08:22 +0000
Message-ID: <292487.c1973460161@nixpkgs.nixlore.dev>
In-Reply-To: <292487@nixpkgs.nixlore.dev>
References: <292487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292487#issuecomment-1973460161
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have three solutions to this problem

1. Canonicalize all pairs so that if they match, we use only one of the values in both places. Works well for Nixpkgs and its implementation.
2. Remove the functions.
3. Don't use `==`.


2 is in progress IIRC, but is a slow deprecation. You're doing 3.

1 is a bit more effective though, because it fixes all comparisons of `nixpkgs.*Platform`.
Could you try add something like this to line 211?

```diff
- apply = lib.systems.elaborate;
+ apply = inputBuildPlatform:
+   let elaborated = lib.systems.elaborate inputBuildPlatform;
+   in if lib.systems.equals elaborated cfg.hostPlatform
+     then cfg.hostPlatform  # make identical, so that `==` equality works; see https://github.com/NixOS/nixpkgs/issues/278001
+     else elaborated;
```


(Perhaps relevant are also https://github.com/NixOS/nixpkgs/pull/237512, https://github.com/NixOS/nixpkgs/pull/254763 and related PRs/issues, if you haven't seen them)

That all said, all other modules shouldn't read from anything other than the `pkgs` module argument, which is the single most reliable source of truth. Unfortunately we can't enforce that; would be simpler.
