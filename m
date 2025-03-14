From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jdk: combine meta.platforms of both packages to fix hydra builds for dependent packages
Date: Fri, 14 Mar 2025 01:20:05 +0000
Message-ID: <389625.rc1994529306@nixpkgs.nixlore.dev>
In-Reply-To: <389625.patch.d1ad3425f977@nixpkgs.nixlore.dev>
References: <389625@nixpkgs.nixlore.dev> <389625.patch.d1ad3425f977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389625#discussion_r1994529306
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
> @@ -7,27 +7,46 @@ with pkgs;
> [...]
> +          mergeMetaPlatforms =
> +            jdk: other:
> +            jdk
> +            // {
> +              meta = jdk.meta // {
> +                platforms = lib.unique (jdk.meta.platforms ++ other.meta.platforms);
> +              };
> +            };

```suggestion
```

Isn't this already in scope from the top of the file?
