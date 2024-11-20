From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVars: allow exemptions
Date: Wed, 20 Nov 2024 14:21:18 +0000
Message-ID: <357395.c2488713353@nixpkgs.nixlore.dev>
In-Reply-To: <357395@nixpkgs.nixlore.dev>
References: <357395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357395#issuecomment-2488713353
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fine with either `false` or `null` as a sentinel value, and if @emilazy prefers `null`, that tips the scales.

The argument in favor of `false` is that it's much less commonly used in package argument lists, so `inherit foo` is less likely to pass it through.

Consider:

```
{ lib, stdenv, dep, optionalDep ? null }:

...
   (replaceVars ./patch { inherit dep optionalDep; })
```

It's kind of a weak argument, and if we adopt a sentinel-based approach at all, `null` is a fine thing to settle on.

I originally used `builtins.toString` on the values passed in, and was guided out of that decision -- and very glad of it now, since `true`, `false,` `null`, and many other values aren't stringified but rather raise evaluation errors.

As @wolfgangwalther points out, `"@foo@"` isn't a good sentinel because it looks like any other string value, and hence would take substantially more logic to avoid. While it could be done, it would up the "magic factor" of the `replaceVars` expressions, and so I think we should not do it.

The really rogue sentinel value option is `replaceVars` itself.

```
replaceVars ./something { foo = replaceVars; }
```

There's some language that advocates against well-known sentinels in favor of these bespoke, qunine-ish beasts, but it's slipping my mind at the moment. I prefer `null` on familiarity grounds.
