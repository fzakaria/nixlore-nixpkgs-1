From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tone: 0.1.5 -> 0.2.3
Date: Mon, 16 Dec 2024 14:31:52 +0000
Message-ID: <364325.rc1886919762@nixpkgs.nixlore.dev>
In-Reply-To: <364325.rc1885429897@nixpkgs.nixlore.dev>
References: <364325@nixpkgs.nixlore.dev> <364325.rc1885429897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364325#discussion_r1886919762
X-GitHub-Login: corngood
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

I just tested this on both darwin archs, and it works at least enough to do `--help` and `--version`.

I think we should remove `broken` and let it be added if/when actual problems are discovered.
