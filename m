From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-conventional-commits: init at 2.7.2
Date: Wed, 22 Jan 2025 03:33:20 +0000
Message-ID: <373930.rc1924645562@nixpkgs.nixlore.dev>
In-Reply-To: <373930.rc1924149875@nixpkgs.nixlore.dev>
References: <373930@nixpkgs.nixlore.dev> <373930.rc1924149875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373930#discussion_r1924645562
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-conventional-commits/package.nix b/pkgs/by-name/gi/git-conventional-commits/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,share/git-conventional-commits}
> +    cp cli.js git-conventional-commits.default.yaml commit-msg.sh $out/share/git-conventional-commits
> +    cp -r lib/ node_modules/ $out/share/git-conventional-commits
> +    ln -s $out/share/git-conventional-commits/cli.js $out/bin/git-conventional-commits

You are right. it still works after removing `installPhase`. I really appreciate all the work done by the toolchain developers!
