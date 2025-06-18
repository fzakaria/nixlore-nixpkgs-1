From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyroscope: init at 1.13.4
Date: Wed, 18 Jun 2025 03:11:06 +0000
Message-ID: <417723.rc2153550517@nixpkgs.nixlore.dev>
In-Reply-To: <417723.patch.6fb2de92136f@nixpkgs.nixlore.dev>
References: <417723@nixpkgs.nixlore.dev> <417723.patch.6fb2de92136f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417723#discussion_r2153550517
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyroscope/package.nix b/pkgs/by-name/py/pyroscope/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  ldflags = [
> +    "-X=github.com/grafana/pyroscope/pkg/util/build.Branch=${finalAttrs.src.rev}"
> +    "-X=github.com/grafana/pyroscope/pkg/util/build.Version=${finalAttrs.version}"
> +    "-X=github.com/grafana/pyroscope/pkg/util/build.Revision=${finalAttrs.src.rev}"
> +    "-X=github.com/grafana/pyroscope/pkg/util/build.BuildDate=1970-01-01T00:00:00Z"
> +  ];
> +

```suggestion

  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd pyroscope \
      --bash <($out/bin/pyroscope completion bash) \
      --fish <($out/bin/pyroscope completion fish) \
      --zsh <($out/bin/pyroscope completion zsh)
  '';

```
I guess the other command also has completions?
