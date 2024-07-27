From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.strings.concatMapAttrsStringSep: init
Date: Sat, 27 Jul 2024 00:27:46 +0000
Message-ID: <330010.c2253674631@nixpkgs.nixlore.dev>
In-Reply-To: <330010@nixpkgs.nixlore.dev>
References: <330010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330010#issuecomment-2253674631
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `concatMapStringsSep` has put us on a [slippery slope](https://wiki.haskell.org/Fairbairn_threshold)

@roberth Thank you for sharing insight into the structural problem of adding all these composite functions. Providing reusable and composable parts is indeed better than pouring all the combinations of `concat[I][Map]String[Attr]s[Sep]` into `lib.strings`.

> 4\. Wait for Nixpkgs to bump `lib/minver.nix`. There's 2.3 hold-outs in the community, so may have to compromise on a backport and point release.

I didn't find explicit documentation about the lifecycle of each Nix version and the backport policy, and Nixpkgs's `lib/minver.nix` seems to have stayed at `2.3` for years. (Is it a result of the 2.4 CLI changing controversy?) Does Nixpkgs adopt any new Language features developed after Nix 2.3?

> ```nix
> concatStringsSep "\n" <| unique <| mapAttrs (k: v: f k v) <| attrs
> ```
As for the current standard library, `mapAttrs` maps between attribute sets, and the equivalent representation of `concatMapStringAttrsSep (k: v: f k v) attrs` with `mapAttrs` would be
```nix
concatStringsSep "\n" (attrValues (mapAttrs (k: v: f k v) attrs))
```
With the pipe operator, it would be
```nix
concatStringsSep "\n" <| attrValues <| mapAttrs  (k: v: f k v) <| attrs
```
Or the other direction.

I'll restructure the `tests.overriding.tests` with the `mapAttrs`-based pattern in another PR so that the test writing experience of overriding-related features would be smoother.
