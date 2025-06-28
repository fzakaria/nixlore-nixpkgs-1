From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-atlas-cli: merge previous init pr
Date: Sat, 28 Jun 2025 16:34:30 +0000
Message-ID: <385465.rc2173412947@nixpkgs.nixlore.dev>
In-Reply-To: <385465.rc2173405570@nixpkgs.nixlore.dev>
References: <385465@nixpkgs.nixlore.dev> <385465.rc2173405570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385465#discussion_r2173412947
X-GitHub-Login: iamanaws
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

I don't think we need to do it explicitly, [nixpkgs-update](https://github.com/nix-community/nixpkgs-update) should handle it automatically as it is a simple version format
