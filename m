From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] compiler-explorer: init at 10723
Date: Fri, 01 Mar 2024 14:51:35 +0000
Message-ID: <290706.rc1509115716@nixpkgs.nixlore.dev>
In-Reply-To: <290706.rc1508608973@nixpkgs.nixlore.dev>
References: <290706@nixpkgs.nixlore.dev> <290706.rc1508608973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290706#discussion_r1509115716
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/compiler-explorer/package.nix b/pkgs/by-name/co/compiler-explorer/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +    # Output some magic for GH to set the branch name and release name
> +
> +    # Run to make sure we haven't just made something that won't work
> +    node --no-warnings=ExperimentalWarning --loader ts-node/esm ./app.js --version --dist
> +
> +    cd ../..
> +    rsync -av out/dist/ $out/
> +    rsync -av out/webpack/static/ $out/static/

rsync is neeeded because I'm merging the results of dist/static with the results of webpack.
