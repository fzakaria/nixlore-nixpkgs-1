From: "aileot" <aileot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gibo: 1.0.6 -> 3.0.14
Date: Mon, 14 Jul 2025 15:12:44 +0000
Message-ID: <422670.rc2205185806@nixpkgs.nixlore.dev>
In-Reply-To: <422670.patch.020ec9e45c9a@nixpkgs.nixlore.dev>
References: <422670@nixpkgs.nixlore.dev> <422670.patch.020ec9e45c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422670#discussion_r2205185806
X-GitHub-Login: aileot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gibo/package.nix b/pkgs/by-name/gi/gibo/package.nix
> @@ -1,40 +1,52 @@
> [...]
> -    cp gibo $out/bin
> -    cp gibo-completion.bash $out/share/bash-completion/completions
> +  vendorHash = "sha256-pD+7yvBydg1+BQFP0G8rRYTCO//Wg/6pzY19DLs42Gk=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/simonwhitaker/gibo/cmd.version=v${finalAttrs.version}"

I specified the version with the prefix "v" respecting the tag name, but it turned out redundant. The release only outputs `3.0.14`.
Should I rebase the commit?
