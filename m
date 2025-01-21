From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-conventional-commits: init at 2.7.2
Date: Tue, 21 Jan 2025 17:48:40 +0000
Message-ID: <373930.rc1924149875@nixpkgs.nixlore.dev>
In-Reply-To: <373930.patch.2206f31a0daf@nixpkgs.nixlore.dev>
References: <373930@nixpkgs.nixlore.dev> <373930.patch.2206f31a0daf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373930#discussion_r1924149875
X-GitHub-Login: donovanglover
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

Ideally `installPhase` wouldn't be needed and `buildNpmPackage` would handle this.
