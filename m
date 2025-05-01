From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Thu, 01 May 2025 14:25:32 +0000
Message-ID: <402086.rc2070332719@nixpkgs.nixlore.dev>
In-Reply-To: <402086.rc2070263273@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev> <402086.rc2070263273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#discussion_r2070332719
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    owner = "apple";
> +    repo = "pkl";
> +    tag = finalAttrs.version;
> +    hash = "sha256-5MLSgG1JBxwMKvbp8lZytF7FdBPD0gQSJU+Woh+fCB8=";
> +    leaveDotGit = true;
> +    postFetch = ''
> +      pushd $out
> +      git rev-parse --short HEAD > .commit-hash

`--short=8` should always return exactly the first 8 characters, no? Which is what that pkl maintainer in the comment wanted. I guess unless the commit is ambiguous when referenced by only its first 8 characters, which seems to be very rare.
