From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goimports from gotools seems to depend on go at runtime in some cases.
Date: Thu, 20 Mar 2025 08:56:35 +0000
Message-ID: <390770.rc2005094811@nixpkgs.nixlore.dev>
In-Reply-To: <390770.patch.6138dca06f32@nixpkgs.nixlore.dev>
References: <390770@nixpkgs.nixlore.dev> <390770.patch.6138dca06f32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390770#discussion_r2005094811
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotools/package.nix b/pkgs/by-name/go/gotools/package.nix
> @@ -16,23 +18,31 @@ buildGoModule rec {
> [...]
>      mkdir -p $out/nix-support
>      substitute ${./setup-hook.sh} $out/nix-support/setup-hook \
>        --subst-var-by bin $out
>    '';
>  
> +  postFixup = ''
> +    wrapProgram $out/bin/goimports \
> +      --prefix PATH : ${lib.makeBinPath [ go ]}

This should be suffix
