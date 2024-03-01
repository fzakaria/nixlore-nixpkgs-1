From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc-bin: init at 3.0.20
Date: Fri, 01 Mar 2024 10:46:11 +0000
Message-ID: <291405.rc1508817237@nixpkgs.nixlore.dev>
In-Reply-To: <291405.patch.a7a387677375@nixpkgs.nixlore.dev>
References: <291405@nixpkgs.nixlore.dev> <291405.patch.a7a387677375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291405#discussion_r1508817237
X-GitHub-Login: SuperSandro2000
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

Please just list the attrs as a list of strings, There should be only really two here anyway.
