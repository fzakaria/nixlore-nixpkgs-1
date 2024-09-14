From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: lowercase symbolic link
Date: Sat, 14 Sep 2024 21:04:04 +0000
Message-ID: <341694.rc1759819336@nixpkgs.nixlore.dev>
In-Reply-To: <341694.patch.074fd2032c1a@nixpkgs.nixlore.dev>
References: <341694@nixpkgs.nixlore.dev> <341694.patch.074fd2032c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341694#discussion_r1759819336
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
> @@ -67,11 +69,16 @@ in stdenv.mkDerivation rec {
> [...]
> +    ln -s $out/opt/cypress/Cypress $out/bin/cypress
>      runHook postInstall
>    '';
>  
> +  postFixup = ''
> +    # exit with 1 after 25.05
> +    makeWrapper $out/opt/cypress/Cypress $out/bin/Cypress \
> +      --run 'echo 'Warning: Use the lowercase cypress executable instead of the capitalized one.'

```suggestion
      --run 'echo "Warning: Use the lowercase cypress executable instead of the capitalized one."'
```

When using quotes inside quotes you have to use a different type or escape with `\`
