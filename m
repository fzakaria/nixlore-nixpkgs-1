From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cup-docker{,-noserver}: init at 3.4.0
Date: Fri, 11 Jul 2025 03:58:48 +0000
Message-ID: <412710.rc2199487401@nixpkgs.nixlore.dev>
In-Reply-To: <412710.rc2196283159@nixpkgs.nixlore.dev>
References: <412710@nixpkgs.nixlore.dev> <412710.rc2196283159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412710#discussion_r2199487401
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  version = "3.4.0";
> +  src = fetchFromGitHub {
> +    owner = "sergi0g";
> +    repo = "cup";
> +    tag = "v${version}";
> +    hash = "sha256-ciH3t2L2eJhk1+JXTqEJSuHve8OuVod7AuQ3iFWmKRE=";
> +  };
> +  web = stdenvNoCC.mkDerivation (finalAttrs: {

What makes this one so special is that bun acts a bit like a static site generator. IE no binaries. While sub-optimal i have determined that the output is highly reproducible. 

I have worked with pnpm packages in the past and do understand how that system works. I just don't want to roll my own custom solution when there is already a pr that is working on a general solution.

This really is just a temporary solution till the bun dep-getter is added.

> You should have waited for a proper bun builder

We do have a lot of bun packages. I see no reason why i should wait for a pr that isn't even merge ready and could slug around for months to come.
