From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tone: 0.1.5 -> 0.2.3
Date: Sat, 14 Dec 2024 23:56:16 +0000
Message-ID: <364325.rc1885429897@nixpkgs.nixlore.dev>
In-Reply-To: <364325.patch.152ca0510ef9@nixpkgs.nixlore.dev>
References: <364325@nixpkgs.nixlore.dev> <364325.patch.152ca0510ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364325#discussion_r1885429897
X-GitHub-Login: gepbird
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

Interesting pattern, and make sense since upstream supports these platforms and we only tested the linux build, but I haven't seen packages being marked as broken without someone observing the failure.

Nit:
```suggestion
    platforms = with lib.platforms; linux ++ darwin ++ windows;
    broken = !stdenvNoCC.isLinux;
```
