From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwtch-ui: init at 1.15.0
Date: Sat, 23 Nov 2024 16:26:58 +0000
Message-ID: <320396.rc1855221774@nixpkgs.nixlore.dev>
In-Reply-To: <320396.rc1853639995@nixpkgs.nixlore.dev>
References: <320396@nixpkgs.nixlore.dev> <320396.rc1853639995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320396#discussion_r1855221774
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwtch/package.nix b/pkgs/by-name/cw/cwtch/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +      --replace-fail '$(shell git log -1 --format=%cd --date=format:%G-%m-%d-%H-%M)' 1980-01-01-00-00
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    make linux
> +    runHook postBuild
> +  '';

I tried this and it doesn't work because it doesn't run any of the custom build infrastructure in this package.
