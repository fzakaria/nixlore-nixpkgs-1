From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghcjs: remove at 8.10.7
Date: Tue, 09 Sep 2025 19:58:43 +0000
Message-ID: <422342.c3272087438@nixpkgs.nixlore.dev>
In-Reply-To: <422342@nixpkgs.nixlore.dev>
References: <422342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422342#issuecomment-3272087438
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that 60dfb9bae8400764fe013dbab8cf9d79998ed74e `haskell.compiler.ghcjs: remove at 8.10.7` broke the eval of  `haskell.packages.ghc902Binary.apply-refact` in `master` as:

```
$ nix build --no-link -f. haskell.packages.ghc902Binary.apply-refact
error: attribute 'apply-refact_0_9_3_0' missing
   at pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix:175:18:
      174|
      175|   apply-refact = self.apply-refact_0_9_3_0;
         |                  ^
      176|
```

Proposed possible change as:
- https://github.com/NixOS/nixpkgs/pull/441567
