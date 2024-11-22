From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copacetic: init at 0.9.0
Date: Fri, 22 Nov 2024 09:06:58 +0000
Message-ID: <357407.rc1853555541@nixpkgs.nixlore.dev>
In-Reply-To: <357407.patch.08239ae70716@nixpkgs.nixlore.dev>
References: <357407@nixpkgs.nixlore.dev> <357407.patch.08239ae70716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357407#discussion_r1853555541
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copacetic/package.nix b/pkgs/by-name/co/copacetic/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  postInstall = ''
> +    mv $out/bin/copacetic $out/bin/copa
> +    installShellCompletion --cmd copa \
> +      --bash <($out/bin/copa completion bash) \
> +      --fish <($out/bin/copa completion fish) \
> +      --zsh <($out/bin/copa completion zsh)
> +  '';

```suggestion
  postInstall = ''
    mv $out/bin/copacetic $out/bin/copa
  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd copa \
      --bash <($out/bin/copa completion bash) \
      --fish <($out/bin/copa completion fish) \
      --zsh <($out/bin/copa completion zsh)
  '';
```
