From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-fish: revert part of #269493
Date: Mon, 18 Mar 2024 20:43:50 +0000
Message-ID: <296959.rc1529249969@nixpkgs.nixlore.dev>
In-Reply-To: <296959.patch.62322ebbbeda@nixpkgs.nixlore.dev>
References: <296959@nixpkgs.nixlore.dev> <296959.patch.62322ebbbeda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296959#discussion_r1529249969
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/oh-my-fish/package.nix b/pkgs/by-name/oh/oh-my-fish/package.nix
> @@ -36,12 +36,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      name = "omf-install";
> -      src = ./omf-install;
> -      OMF = placeholder "out";
> -      inherit fish runtimeShell;
> -    }} $out/bin/omf-install
> +    cat << EOF > $out/bin/omf-install
> +    #!${runtimeShell}
> +    ${fish}/bin/fish \\

```suggestion
    ${lib.getExe fish} \\
```
