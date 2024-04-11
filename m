From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubeswitch: fix broken package; add nixos module
Date: Thu, 11 Apr 2024 22:16:01 +0000
Message-ID: <288162.rc1561811712@nixpkgs.nixlore.dev>
In-Reply-To: <288162.patch.e44c60ebad02@nixpkgs.nixlore.dev>
References: <288162@nixpkgs.nixlore.dev> <288162.patch.e44c60ebad02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288162#discussion_r1561811712
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kubeswitch/default.nix b/pkgs/development/tools/kubeswitch/default.nix
> @@ -19,22 +19,28 @@ buildGoModule rec {
> [...]
> -  };
> +  nativeBuildInputs = [ installShellFiles ];
>  
>    postInstall = ''
> -    mv $out/bin/main $out/bin/switch
> +    mv $out/bin/main $out/bin/switcher
> +    for shell in bash zsh fish; do
> +      $out/bin/switcher --cmd switcher  completion $shell > switcher.$shell

```suggestion
      $out/bin/switcher --cmd switcher completion $shell > switcher.$shell
```
Empty space
