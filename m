From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bandwhich: add shell completions and man page, add `meta.changelog`
Date: Wed, 31 Jan 2024 00:15:47 +0000
Message-ID: <285103.rc1472147748@nixpkgs.nixlore.dev>
In-Reply-To: <285103.patch.8535f629910b@nixpkgs.nixlore.dev>
References: <285103@nixpkgs.nixlore.dev> <285103.patch.8535f629910b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285103#discussion_r1472147748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bandwhich/default.nix b/pkgs/tools/networking/bandwhich/default.nix
> @@ -23,11 +23,25 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    export BANDWHICH_GEN_DIR=_shell-files
> +    mkdir -p $BANDWHICH_GEN_DIR
> +  '';
> +
> +  postInstall = ''
> +    installManPage $BANDWHICH_GEN_DIR/bandwhich.1
> +
> +    installShellCompletion $BANDWHICH_GEN_DIR/bandwhich.{bash,fish} \

Does this work like it should? I would expect the below to work reliable.


```suggestion
    installShellCompletion --cmd bandwhich \
      --bash $BANDWHICH_GEN_DIR/bandwhich.bash \
      --fish $BANDWHICH_GEN_DIR/bandwhich.fish \
```
