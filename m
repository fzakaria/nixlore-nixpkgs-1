From: "einetuer" <einetuer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: add fish completions
Date: Wed, 29 Jan 2025 13:01:14 +0000
Message-ID: <377736.rc1933837984@nixpkgs.nixlore.dev>
In-Reply-To: <377736.rc1933827207@nixpkgs.nixlore.dev>
References: <377736@nixpkgs.nixlore.dev> <377736.rc1933827207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377736#discussion_r1933837984
X-GitHub-Login: einetuer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-container/package.nix b/pkgs/by-name/ni/nixos-container/package.nix
> @@ -33,9 +33,14 @@ replaceVarsWith {
> [...]
> -    cp ${./nixos-container-completion.sh} $t/nixos-container
> +    bashcomp=$out/share/bash-completion/completions
> +    fishcomp=$out/share/fish/vendor_completions.d
> +
> +    mkdir -p $bashcomp $fishcomp
> +
> +    cp ${./nixos-container-completion.sh} $bashcomp/nixos-container
> +    cp ${./nixos-container-completion.fish} $fishcomp/nixos-container.fish

huh, didnt now that existed. thanks!
