From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: init
Date: Thu, 14 Nov 2024 16:55:18 +0000
Message-ID: <354029.rc1842586170@nixpkgs.nixlore.dev>
In-Reply-To: <354029.patch.9e6ece3ee14c@nixpkgs.nixlore.dev>
References: <354029@nixpkgs.nixlore.dev> <354029.patch.9e6ece3ee14c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354029#discussion_r1842586170
X-GitHub-Login: Scrumplex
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

nit

Python's documentation says this:

> Returns the computer’s network name (may not be fully qualified!). An empty string is returned if the value cannot be determined.

I think we should safeguard against an empty value at least.

We should also consider moving this out of the model, as it makes this model impure. I personally would expect models/data classes to behave the same no matter the environment.
