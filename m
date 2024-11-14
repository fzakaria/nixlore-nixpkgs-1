From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: init
Date: Thu, 14 Nov 2024 18:02:24 +0000
Message-ID: <354029.rc1842674029@nixpkgs.nixlore.dev>
In-Reply-To: <354029.rc1842586170@nixpkgs.nixlore.dev>
References: <354029@nixpkgs.nixlore.dev> <354029.rc1842586170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354029#discussion_r1842674029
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

Did a few changes:
- Add a new `hostname` argument for `Flake.parse()`, so this method is pure now
- Moved the call to `platform.node()` to `Flake.from_arg()` since that function already had some more complex logic
- Add test cases for empty string `hostname`
