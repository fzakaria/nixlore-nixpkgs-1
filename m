From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: init
Date: Thu, 14 Nov 2024 17:09:15 +0000
Message-ID: <354029.rc1842606157@nixpkgs.nixlore.dev>
In-Reply-To: <354029.rc1842586170@nixpkgs.nixlore.dev>
References: <354029@nixpkgs.nixlore.dev> <354029.rc1842586170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354029#discussion_r1842606157
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
> @@ -0,0 +1,116 @@
> [...]
> +
> +    @classmethod
> +    def parse(cls, flake_str: str) -> Flake:
> +        m = cls._re.match(flake_str)
> +        assert m is not None, f"got no matches for {flake_str}"
> +        attr = m.group("attr")
> +        if not attr:
> +            hostname = platform.node() or "default"

> I think we should safeguard against an empty value at least.

The `or` should safeguard against empty value because empty strings in Python evaluates to false:

```
>>> print("" or "something")
something
```

Unless you meant to validate and return an error? Not sure if it would make much sense in this case.

> We should also consider moving this out of the model, as it makes this model impure. I personally would expect models/data classes to behave the same no matter the environment.

I am also conflicted by this, but this was the easiest way I found to keep compatibility with the logic from old `nixos-rebuild`.

I think it is fine, at least for now, especially because the model itself is still pure, this is just an alternative way to create an instance that is smarter about the logic.
