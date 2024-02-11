From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spooftooph: init at 0.5.2
Date: Sun, 11 Feb 2024 01:03:37 +0000
Message-ID: <287874.rc1485399092@nixpkgs.nixlore.dev>
In-Reply-To: <287874.patch.0ffbb2a4eee0@nixpkgs.nixlore.dev>
References: <287874@nixpkgs.nixlore.dev> <287874.patch.0ffbb2a4eee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287874#discussion_r1485399092
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spooftooph/package.nix b/pkgs/by-name/sp/spooftooph/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    bluez
> +    ncurses
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace makefile \
> +      --replace-fail /usr/bin $out/bin
> +  '';

I'm pretty sure this can be done with `makeFlags` somehow, but for some reason my machine insists on building world from scratch while testing this, so I can't say for sure exactly how to do it at the moment.

Could you try something like this?

```suggestion
  makeFlags = [ "BIN=$(out)/bin" ];
```
