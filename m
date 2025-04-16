From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-ci-local: remove unused dependencies
Date: Wed, 16 Apr 2025 03:49:11 +0000
Message-ID: <397276.rc2045954566@nixpkgs.nixlore.dev>
In-Reply-To: <397276.rc2044413621@nixpkgs.nixlore.dev>
References: <397276@nixpkgs.nixlore.dev> <397276.rc2044413621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397276#discussion_r2045954566
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-ci-local/package.nix b/pkgs/by-name/gi/gitlab-ci-local/package.nix
> @@ -26,6 +26,33 @@ buildNpmPackage rec {
> [...]
> +    #
> +    # This does not affect the behavior. On npm `re2` does not ship
> +    # the build directory and downloads a prebuilt version of the
> +    # `re2.node` binary. This method produces the same result.
> +    cp $NODE_MODULES/re2/build/Release/re2.node re2.node
> +    strip -x re2.node
> +    rm -rf $NODE_MODULES/re2/build
> +    install -Dt $NODE_MODULES/re2/build/Release re2.node

Thank you for the review!
I was not aware of using shopt to exclude files.
However, I do not think shopt makes it much cleaner.

Here is an example using shopt. Since the glob only works for the current directory, rm needs to be called multiple times to clean the directory.
```shell
(
  shopt -s extglob
  cd $NODE_MODULES/re2/build/Release
  rm -rf !(re2.node)
  cd ..
  rm -rf !(Release)
)
strip $NODE_MODULES/re2/build/Release/re2.node
```

There is another way using find which looks better but leaves some empty directories.
```shell
find $NODE_MODULES/re2/build -type f ! -name re2.node -delete
strip $NODE_MODULES/re2/build/Release/re2.node
```

Let me know if you prefer one option or if I missed a better one.
