From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: fix shell completions when cross compiling
Date: Sun, 31 Dec 2023 10:49:52 +0000
Message-ID: <271072.rc1438863340@nixpkgs.nixlore.dev>
In-Reply-To: <271072.rc1438596733@nixpkgs.nixlore.dev>
References: <271072@nixpkgs.nixlore.dev> <271072.rc1438596733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271072#discussion_r1438863340
X-GitHub-Login: uninsane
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

✅ applied
