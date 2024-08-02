From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Fri, 02 Aug 2024 02:30:40 +0000
Message-ID: <330589.c2264393735@nixpkgs.nixlore.dev>
In-Reply-To: <330589@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#issuecomment-2264393735
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The core of `extendDerivation` and `adaptMkDerivation` is quite small.

```nix
{
  extendMkDerivation' = mkDerivationBase: attrsOverlay:
    fpargs: (mkDerivationBase fpargs).overrideAttrs attrsOverlay;
  adaptMkDerivation' = mkDerivationBase: adaptArgs:
    fpargs: mkDerivationBase (finalAttrs: adaptArgs finalAttrs (lib.toFunction fpargs finalAttrs));
}
```

I would say `extendMkDerivation'` cannot be simplified further.  However, for `adaptMkDerivation'`, there are other possible implementations, such as doing the filtering inside `stdenv.mkDerivation` like the [rust PR][1] does.

Are you happy with vendoring those two simplified versions?  Or do you still think it is better to block this PR on https://github.com/NixOS/nixpkgs/pull/234651 to reach a consensus?

I do not know how to make progress on https://github.com/NixOS/nixpkgs/pull/234651.  That PR seems to have been blocked in the wait-for-review state for [5 months][3].

Understanding the `finalAttrs` pattern for elisp builders does solve problems, such as making it easy to override some elisp [pakcages][2].

[1]: https://github.com/NixOS/nixpkgs/pull/194475/files#diff-282a02cc3871874f16401347d8fadc90d59d7ab11f6a99eaa5173c3867e1a160R300
[2]: https://github.com/NixOS/nixpkgs/pull/329709
[3]: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-2012342972
