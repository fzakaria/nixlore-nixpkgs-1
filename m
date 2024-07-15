From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kyverno-chainsaw: add shell completion, version test, update script
Date: Mon, 15 Jul 2024 14:44:23 +0000
Message-ID: <326857.rc1677949862@nixpkgs.nixlore.dev>
In-Reply-To: <326857.patch.636277d59dd1@nixpkgs.nixlore.dev>
References: <326857@nixpkgs.nixlore.dev> <326857.patch.636277d59dd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326857#discussion_r1677949862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ky/kyverno-chainsaw/package.nix b/pkgs/by-name/ky/kyverno-chainsaw/package.nix
> @@ -14,14 +23,32 @@ buildGoModule rec {
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
>    doCheck = false; # requires running kubernetes
>  
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    for shell in bash fish zsh; do
> +      $out/bin/${meta.mainProgram} completion $shell > ${pname}.$shell
> +      installShellCompletion ${pname}.$shell

```suggestion
       > ${pname}.$shell
      installShellCompletion --cmd kyverno-chainsaw \
        --$shell <($out/bin/chainsaw completion $shell)
```
