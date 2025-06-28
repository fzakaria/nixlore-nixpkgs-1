From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-atlas-cli: merge previous init pr
Date: Sat, 28 Jun 2025 16:28:44 +0000
Message-ID: <385465.rc2173405570@nixpkgs.nixlore.dev>
In-Reply-To: <385465.patch.297dac57387f@nixpkgs.nixlore.dev>
References: <385465@nixpkgs.nixlore.dev> <385465.patch.297dac57387f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385465#discussion_r2173405570
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mongodb-atlas-cli/package.nix b/pkgs/by-name/mo/mongodb-atlas-cli/package.nix
> @@ -12,46 +13,48 @@ buildGoModule rec {
> [...]
>        --zsh <($out/bin/atlas completion zsh)
>    '';
> 
>    passthru = {
> -    updateScript = nix-update-script {
> -      extraArgs = [ "--version-regex=atlascli/v(.+)" ];
> -    };
> +    updateScript = nix-update-script { };

That's not a good change, we need the `--version-regex` to detect new versions
