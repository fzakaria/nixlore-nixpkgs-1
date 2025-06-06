From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] az-pim-cli: fix version command, don't use emulator for shell completions
Date: Fri, 06 Jun 2025 05:57:47 +0000
Message-ID: <414070.rc2131558808@nixpkgs.nixlore.dev>
In-Reply-To: <414070.patch.a0b8a9def87d@nixpkgs.nixlore.dev>
References: <414070@nixpkgs.nixlore.dev> <414070.patch.a0b8a9def87d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414070#discussion_r2131558808
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/az-pim-cli/package.nix b/pkgs/by-name/az/az-pim-cli/package.nix
> @@ -20,29 +18,34 @@ buildGoModule (finalAttrs: {
> [...]
> -        --zsh <(${emulator} $out/bin/az-pim-cli completion zsh)
> -    ''
> -  );
> +  env.CGO_ENABLED = 0;
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

-w can be dropped, it's included in -s
