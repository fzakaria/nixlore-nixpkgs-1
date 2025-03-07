From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-of-theseus: init at unstable-2023-11-25
Date: Fri, 07 Mar 2025 23:42:45 +0000
Message-ID: <386169.rc1985848559@nixpkgs.nixlore.dev>
In-Reply-To: <386169.patch.e41382f92d99@nixpkgs.nixlore.dev>
References: <386169@nixpkgs.nixlore.dev> <386169.patch.e41382f92d99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386169#discussion_r1985848559
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-of-theseus/package.nix b/pkgs/by-name/gi/git-of-theseus/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "0.3.4";
> +
> +  # Source is not published to PyPI, have to use fetchFromGitHub.
> +  # Also, version tags are inconsistently used, so we have to use a commit hash.
> +  # i.e. https://github.com/erikbern/git-of-theseus/commit/1d77f082a9b25fb3a0c541641722cd4836135362#commitcomment-141438900
> +  src = fetchFromGitHub {
> +    owner = "erikbern";
> +    repo = pname;

use of pname like this is an anti-pattern and breaks overrides

NIT: Also, the comment about PyPI isn't necessary as fetchFromGitHub is preferred anyways
