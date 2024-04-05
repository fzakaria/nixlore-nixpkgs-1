From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: Add support for nuget.config
Date: Fri, 05 Apr 2024 17:08:48 +0000
Message-ID: <296134.rc1554015858@nixpkgs.nixlore.dev>
In-Reply-To: <296134.rc1553961514@nixpkgs.nixlore.dev>
References: <296134@nixpkgs.nixlore.dev> <296134.rc1553961514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296134#discussion_r1554015858
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
> @@ -18,30 +18,75 @@ trap 'rm -r "$tmp"' EXIT
> [...]
> +                 echo "${sources["$skey"]}"
> +                 shopt -u nocasematch
> +                 return
> +             fi
> +        fi
> +    done
> +    shopt -u nocasematch
> +    echo https://api.nuget.org/v3/index.json

yeah, that's true, to correspond with the default in nix, but it won't ever use it if it wasn't in the config
