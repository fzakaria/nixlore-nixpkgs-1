From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] normaliz: init at 3.10.1
Date: Thu, 18 Jan 2024 10:15:24 +0000
Message-ID: <272530.rc1457222471@nixpkgs.nixlore.dev>
In-Reply-To: <272530.patch.dddcbfae8336@nixpkgs.nixlore.dev>
References: <272530@nixpkgs.nixlore.dev> <272530.patch.dddcbfae8336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272530#discussion_r1457222471
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/normaliz/package.nix b/pkgs/by-name/no/normaliz/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    autoreconfHook
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://www.normaliz.uni-osnabrueck.de/";
> +    description = "An open source tool for computations in affine monoids, vector configurations, lattice polytopes, and rational cones";
> +    maintainers = with maintainers; [ yannickulrich ];
> +    platforms = platforms.linux;

According to https://github.com/Normaliz/Normaliz#platforms, there are a few more target platforms. FreeBSD seems to have successfully [packaged libnormaliz](https://repology.org/project/libnormaliz/versions) as well, so I'm assuming it would run on most unix systems.

```suggestion
    platforms = with platforms; unix ++ windows;
```
