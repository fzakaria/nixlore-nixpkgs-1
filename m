From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tic-80: init at 1.1.2837
Date: Sat, 24 Feb 2024 14:21:07 +0000
Message-ID: <291129.rc1501559377@nixpkgs.nixlore.dev>
In-Reply-To: <291129.patch.e6841d032ed6@nixpkgs.nixlore.dev>
References: <291129@nixpkgs.nixlore.dev> <291129.patch.e6841d032ed6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291129#discussion_r1501559377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tic-80/package.nix b/pkgs/by-name/ti/tic-80/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +    fetchSubmodules = true;
> +    leaveDotGit = true; # Required for TIC-80's version detection via CMake.
> +  };
> +
> +  # To avoid the awkward copyright range of "2017-1980", which would be caused by the
> +  # sandbox environment, hardcode the year of the release.
> +  postUnpack = ''
> +    YEAR_OF_LAST_COMMIT=$(git -C source log -1 --format=%ad --date=format:%Y)

Can we hardcode this to a known good year? We really do not want to rely on .git directory.
