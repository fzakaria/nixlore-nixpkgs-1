From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatic `finalAttrs` pattern migration
Date: Thu, 04 Jul 2024 17:39:03 +0000
Message-ID: <293452.c2209394047@nixpkgs.nixlore.dev>
In-Reply-To: <293452@nixpkgs.nixlore.dev>
References: <293452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293452#issuecomment-2209394047
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yeah the arguments are opposite in `overrideAttrs` and `mkDerivation`
> `mkDerivation` final is first
> `overrideAttrs` prev is first

I wouldn't say "opposite". Here are the valid "signatures":
```nix
{
  # Old-style signatures
  # You can still use them, but they don't cooperate well with multiple overrideAttrs
  # rec { } was commonly used with these signatures, but now it's considered an antipattern
  _ = mkDerivation { };
  _ = overrideAttrs { };
  _ = overrideAttrs (prevAttrs: { });

  # New-style signatures
  # (added in PR 119942)
  _ = mkDerivation (finalAttrs: { });
  _ = overrideAttrs (finatlAttrs: prevAttrs: { });
}
```

`mkDerivation` takes zero or one argument (it never takes `prevAttrs`, because there is no such thing as "previous" attributes, when creating the derivation from scratch) and `overrideAttrs` takes zero, one or two arguments.
