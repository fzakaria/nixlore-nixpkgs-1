From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a function `lib.not` or `lib.trivial.not`
Date: Sat, 15 Feb 2025 14:18:03 +0000
Message-ID: <382289.c2660943813@nixpkgs.nixlore.dev>
In-Reply-To: <382289@nixpkgs.nixlore.dev>
References: <382289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382289#issuecomment-2660943813
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think accepting a function is a bit too surprising, but a name for `a: !a` is helpful for use in higher order functions like `map` or `all`.

> `notAll = not builtins.all;`

This doesn't work.
You could use something _like_ De Morgan's law and make it work with the simple `not`:

> `notAll = builtins.any not;`

-----

Isn't this more straightforward?

```diff
-builtins.all (not builtins.isNull) [1 2 3 null]
+builtins.all (x: x != null) [1 2 3 null]
```
