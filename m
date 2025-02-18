From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snow-plow: init at 0.1.0
Date: Tue, 18 Feb 2025 18:07:28 +0000
Message-ID: <368273.rc1960261817@nixpkgs.nixlore.dev>
In-Reply-To: <368273.patch.41ba76ce7834@nixpkgs.nixlore.dev>
References: <368273@nixpkgs.nixlore.dev> <368273.patch.41ba76ce7834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368273#discussion_r1960261817
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snow-plow/package.nix b/pkgs/by-name/sn/snow-plow/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    installManPage $out/artifacts/*.1
> +    installShellCompletion \
> +      --cmd snow-plow \
> +      --bash $out/artifacts/snow-plow.bash \
> +      --fish $out/artifacts/snow-plow.fish \
> +      --zsh $out/artifacts/_snow-plow
> +
> +    rm -r $out/artifacts

```suggestion
    pushd $(mktemp -d)

    $out/bin/snow-plow gen-man
    for shell in bash fish zsh; do
      $out/bin/snow-plow gen-completion $shell
    done

    installManPage *.1
    installShellCompletion \
      --cmd snow-plow \
      --bash snow-plow.bash \
      --fish snow-plow.fish \
      --zsh _snow-plow

    popd
```
