From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: fix shell completions when cross compiling
Date: Sat, 30 Dec 2023 13:17:42 +0000
Message-ID: <271072.rc1438596733@nixpkgs.nixlore.dev>
In-Reply-To: <271072.patch.71b9377fab4f@nixpkgs.nixlore.dev>
References: <271072@nixpkgs.nixlore.dev> <271072.patch.71b9377fab4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271072#discussion_r1438596733
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ripgrep/default.nix b/pkgs/tools/text/ripgrep/default.nix
> @@ -30,24 +32,24 @@ rustPlatform.buildRustPackage rec {
> [...]
> -      --zsh <($out/bin/rg --generate complete-zsh)
> +      --bash <(${rg} --generate complete-bash) \
> +      --fish <(${rg} --generate complete-fish) \
> +      --zsh <(${rg} --generate complete-zsh)
>    '';
> 
> -  doInstallCheck = true;
> +  doInstallCheck = canRunRg;

I'd switch this back to `true` because it's not executed on cross builds anyways, then I'd merge :+1:
