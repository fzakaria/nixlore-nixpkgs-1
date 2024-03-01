From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc-bin: init at 3.0.20
Date: Fri, 01 Mar 2024 12:16:01 +0000
Message-ID: <291405.rc1508906165@nixpkgs.nixlore.dev>
In-Reply-To: <291405.rc1508817237@nixpkgs.nixlore.dev>
References: <291405@nixpkgs.nixlore.dev> <291405.rc1508817237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291405#discussion_r1508906165
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc-bin/package.nix b/pkgs/by-name/vl/vlc-bin/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    maintainers = with lib.maintainers; [ pcasaretto ];
> +    platforms = lib.systems.inspect.patternLogicalAnd
> +      (lib.systems.inspect.patterns.isDarwin)
> +      (({
> +        "arm64" = lib.systems.inspect.patterns.isAarch64;
> +        "intel64" = lib.systems.inspect.patterns.isx86_64;
> +        "universal" = lib.systems.inspect.patterns.isDarwin;
> +      }).${variant});

I don't like the string format, it looks too low-level; indeed the system string is considered [legacy](https://github.com/NixOS/nixpkgs/blob/9afb0cc001b356186aa5ee81e8fb180617a723aa/lib/meta.nix#L82).

Also I want to be more accurate here: e.g. the intel64 variant does not run on Darwin ARM64.
