From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-ttf: init at 3.2.0, maintainers: add charain
Date: Sun, 16 Mar 2025 11:32:30 +0000
Message-ID: <390310.rc1997565567@nixpkgs.nixlore.dev>
In-Reply-To: <390310.patch.27dfabde2abc@nixpkgs.nixlore.dev>
References: <390310@nixpkgs.nixlore.dev> <390310.patch.27dfabde2abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390310#discussion_r1997565567
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-ttf/package.nix b/pkgs/by-name/sd/sdl3-ttf/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    sha256 = "0hp3r814866bn56m5q70m79b2pw92jj1v39vbabqfn6g1rdz5bks";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/libsdl-org/SDL_ttf/commit/ad2ffa8.patch";
> +      sha256 = "1qyc0dfyyqang2dc2ma9gf3nhl2afafg33hga119jd6lbrbfrq58";
> +    })

```suggestion
    (fetchpatch {
      url = "https://github.com/libsdl-org/SDL_ttf/commit/ad2ffa8.patch?full_index=1";
      hash = "sha256-emf7UnfB6Rl1+R74lsoIvm9ezDZtjHUS/t4k/RxbaYg=";
    })
```
sha256 -> hash. Also with fetching github diffs to patch, do `?full_index=1` or you run the risk of it not being reproducible afaik.
