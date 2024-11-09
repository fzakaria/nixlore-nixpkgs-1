From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{mirakuru,pgsanity}: fix builds
Date: Sat, 09 Nov 2024 22:08:41 +0000
Message-ID: <354774.rc1835535609@nixpkgs.nixlore.dev>
In-Reply-To: <354774.rc1835521771@nixpkgs.nixlore.dev>
References: <354774@nixpkgs.nixlore.dev> <354774.rc1835521771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354774#discussion_r1835535609
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mirakuru/default.nix b/pkgs/development/python-modules/mirakuru/default.nix
> @@ -13,18 +14,23 @@
> [...]
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-I1TKP0ESuBMTcReZf0tryjvGpSpwzofwmOiQqhyr6Zg=";
> +    hash = "sha256-blk4Oclb3+Cj3RH7BhzacfoPFDBIP/zgv4Ct7fawGnQ=";
>    };
>  
> +  patches = [
> +    # https://github.com/ClearcodeHQ/mirakuru/pull/810
> +    ./tmpdir.patch

IIUC this URL is not considered stable enough, because it's from a PR and thus from my fork. So once the PR is merged, my branch / fork deleted - the URL will fail. Since this should still work when checking out an older nixpkgs commit in the future.. it's better to put the patch into the repo.
