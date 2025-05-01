From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Thu, 01 May 2025 13:22:19 +0000
Message-ID: <402086.rc2070263273@nixpkgs.nixlore.dev>
In-Reply-To: <402086.patch.90da7eb1bc0c@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev> <402086.patch.90da7eb1bc0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#discussion_r2070263273
X-GitHub-Login: FliegendeWurst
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

```suggestion
      git rev-parse HEAD > .commit-hash
```
`--short` is not reproducible, the generated hash may get longer if the repository gets more commits.
