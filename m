From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cppadcodegen: init at 2.5.0, python3Packages.pycppad: init at 1.2.4, pinocchio: add cppadcodegen support, eigenpy: clean, coal: clean
Date: Mon, 17 Mar 2025 19:17:22 +0000
Message-ID: <390728.rc1999460815@nixpkgs.nixlore.dev>
In-Reply-To: <390728.rc1999397200@nixpkgs.nixlore.dev>
References: <390728@nixpkgs.nixlore.dev> <390728.rc1999397200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390728#discussion_r1999460815
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cppadcodegen/package.nix b/pkgs/by-name/cp/cppadcodegen/package.nix
> @@ -0,0 +1,195 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-na8o+bqzign2nSk5AQdkIVQm3CIb0oFqEneGnYKQDyg=";
> +  };
> +
> +  patches = [
> +    # Use gtest from nixpkgs instead of downloading it from github
> +    # ref https://github.com/joaoleal/CppADCodeGen/pull/90
> +    ./90.patch

As long as it is not merged, the hash of that url might change, because of git pushs that I could have to make to please upstream author. And the commit could also disappear in the case of git push -f
