From: "ibbem" <ibbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.fileset.gitTracked: Allow clones of shallow repositories
Date: Wed, 31 Jan 2024 23:17:27 +0000
Message-ID: <285301.rc1473600292@nixpkgs.nixlore.dev>
In-Reply-To: <285301.rc1473292249@nixpkgs.nixlore.dev>
References: <285301@nixpkgs.nixlore.dev> <285301.rc1473292249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285301#discussion_r1473600292
X-GitHub-Login: ibbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/tests.sh b/lib/fileset/tests.sh
> @@ -1439,6 +1439,16 @@ if [[ -n "$fetchGitSupportsSubmodules" ]]; then
>  fi
>  rm -rf -- *
>  
> +# shallow = true is not supported on all Nix versions
> +if [[ "$(nix-instantiate --eval --expr "$prefixExpression (versionAtLeast builtins.nixVersion _fetchGitShallowMinver)")" == true ]]; then
> +    createGitRepo full
> +    git clone --depth 1 "file://${PWD}/full" shallow
> +    cd shallow || die "Couldn't create a shallow clone of a Git repository."

- Actually not. I tested it and it fails even if there is only one commit. However, it still makes sense to create a second commit just to be sure and explicit.
- Yeah, makes sense. I didn't notice any additional output.
- Oh. Yeah, I read `set -e` and still forgot about it. I made some bad experiences with a failing `cd` and `rm` afterwards in the past. :)
