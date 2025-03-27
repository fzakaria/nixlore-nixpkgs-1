From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 17.2.0 -> 17.9.1
Date: Thu, 27 Mar 2025 22:25:27 +0000
Message-ID: <392089.rc2017672950@nixpkgs.nixlore.dev>
In-Reply-To: <392089.patch.7dcaf4d07d41@nixpkgs.nixlore.dev>
References: <392089@nixpkgs.nixlore.dev> <392089.patch.7dcaf4d07d41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392089#discussion_r2017672950
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-runner/package.nix b/pkgs/by-name/gi/gitlab-runner/package.nix
> @@ -50,13 +55,26 @@ buildGoModule rec {
> [...]
> +    runHook preBuild
> +    make -j $NIX_BUILD_CORES runner-and-helper-bin-host
> +    runHook postBuild
> +  '';
> +
>    postInstall = ''
> +    mkdir $out/bin
> +    cp out/binaries/gitlab-runner-$GOOS-$GOARCH  $out/bin/gitlab-runner

```
install -Dm755 out/binaries/gitlab-runner-$GOOS-$GOARCH "$out/bin/gitlab-runner"
```
