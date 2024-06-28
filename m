From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sops: add bash/zsh completion
Date: Fri, 28 Jun 2024 13:08:56 +0000
Message-ID: <322572.rc1658720291@nixpkgs.nixlore.dev>
In-Reply-To: <322572.patch.c82362110b76@nixpkgs.nixlore.dev>
References: <322572@nixpkgs.nixlore.dev> <322572.patch.c82362110b76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322572#discussion_r1658720291
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sops/default.nix b/pkgs/tools/security/sops/default.nix
> @@ -17,6 +17,12 @@ buildGoModule rec {
> 
>    ldflags = [ "-s" "-w" "-X github.com/getsops/sops/v3/version.Version=${version}" ];
> 
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    installShellCompletion --cmd sops --bash <($out/bin/sops --generate-bash-completion)

I think the `--generate-bash-completion` is not meant to generate a completion script, instead it generates the completion words:
```console
$ sops --generate-bash-completion
exec-env
exec-file
publish
keyservice
⋮
```
The right solution could be to include a script that uses that flag, similar to:
https://gitlab.archlinux.org/archlinux/packaging/packages/sops/-/blob/9821ec9b759bfb92130e4ccd9e99b48a4ace451d/bash_autocomplete
