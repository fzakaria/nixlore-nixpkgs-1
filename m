From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tone: 0.1.5 -> 0.2.3
Date: Sun, 15 Dec 2024 01:47:52 +0000
Message-ID: <364325.rc1885454432@nixpkgs.nixlore.dev>
In-Reply-To: <364325.rc1885429897@nixpkgs.nixlore.dev>
References: <364325@nixpkgs.nixlore.dev> <364325.rc1885429897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364325#discussion_r1885454432
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tone/package.nix b/pkgs/by-name/to/tone/package.nix
> @@ -1,33 +1,46 @@
> [...]
> -    license = licenses.asl20;
> -    maintainers = [ maintainers.jvanbruegge ];
> -    platforms = platforms.linux;
> +    changelog = "https://github.com/sandreas/tone/releases/tag/v${version}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ jvanbruegge jwillikers ];
> +    platforms = with lib.platforms; linux ++ darwin ++ windows;
> +    broken = !stdenv.hostPlatform.isLinux;

Done. I think that `platforms` is supposed to represent all the platforms a package supports. I don't really have a good way test on a mac, and I don't even want to think about trying to run Nix on Windows, which is why I did it this way. I was recommended this approach when submitting either the `wlink` or `wchisp` package, since Linux was all I'd confirmed as working.
