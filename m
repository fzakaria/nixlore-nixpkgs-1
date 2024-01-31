From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.fileset.gitTracked: Allow clones of shallow repositories
Date: Wed, 31 Jan 2024 18:32:06 +0000
Message-ID: <285301.rc1473292249@nixpkgs.nixlore.dev>
In-Reply-To: <285301.patch.6558e8917779@nixpkgs.nixlore.dev>
References: <285301@nixpkgs.nixlore.dev> <285301.patch.6558e8917779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285301#discussion_r1473292249
X-GitHub-Login: infinisil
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

```suggestion
    # Extra commit such that there's a commit that won't be in the shallow clone
    git -C full commit --allow-empty -q -m extra
    git clone -q --depth 1 "file://${PWD}/full" shallow
    cd shallow
```

- Without the extra commit, older versions could also run this test successfully
- Add `-q` to make the `git clone` silent, such that the script doesn't output anything in the successful case
- No need for the `|| die`, because if `git clone` fails, it will return a non-0 exit code, which will stop the script because `set -e` is set
