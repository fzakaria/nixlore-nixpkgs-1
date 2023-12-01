From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csmash: init at 0.6.6
Date: Fri, 01 Dec 2023 15:06:47 +0000
Message-ID: <268627.rc1412224686@nixpkgs.nixlore.dev>
In-Reply-To: <268627.patch.248de7d44d2c@nixpkgs.nixlore.dev>
References: <268627@nixpkgs.nixlore.dev> <268627.patch.248de7d44d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268627#discussion_r1412224686
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csmash/package.nix b/pkgs/by-name/cs/csmash/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    })
> +    (fetchpatch {
> +      url = "https://ftp5.gwdg.de/pub/linux/gentoo/gentoo-portage/games-simulation/cannonsmash/files/cannonsmash-0.6.6-sizeof-cast.patch";
> +      hash = "sha256-QZW05SLw+3Ly0wgAtfJKV6CnlHqK0k2roDjjA6ayxI4=";
> +    })
> +  ];
> +
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error=format-security";

```suggestion
  hardeningDisable = [ "format" ];
```
