From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ppfetch: init at 0.6.0
Date: Sun, 21 Jul 2024 07:17:29 +0000
Message-ID: <328764.rc1685666786@nixpkgs.nixlore.dev>
In-Reply-To: <328764.r2190255503@nixpkgs.nixlore.dev>
References: <328764@nixpkgs.nixlore.dev> <328764.r2190255503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328764#discussion_r1685666786
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ppfetch/default.nix b/pkgs/tools/misc/ppfetch/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "acf00175113db7e4bcd04f40596494360d232fdf";
> +    sha256 = "sha256-v1l+0MNY8aruoljf9jAzgrpgFiKgqdWTdLv4o78a8kU=";
> +  };
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    install -Dm755 -t $out/bin ppfetch

In Nix installed files are usually not writable
```suggestion
    install -Dm555 -t $out/bin ppfetch
```
