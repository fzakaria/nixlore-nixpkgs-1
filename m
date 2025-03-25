From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Tue, 25 Mar 2025 19:34:52 +0000
Message-ID: <389585.rc2012813618@nixpkgs.nixlore.dev>
In-Reply-To: <389585.patch.762fcb12a961@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev> <389585.patch.762fcb12a961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#discussion_r2012813618
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix
> @@ -51,35 +45,7 @@ vscode-utils.buildVscodeMarketplaceExtension rec {
> [...]
> -    if [[ $version != ${mktplcRef.version} ]]; then
> -      tmp=$(mktemp)
> -      curl -sLo $tmp $(echo ${(import ../mktplcExtRefToFetchArgs.nix mktplcRef).url} | sed "s|${mktplcRef.version}|$version|")
> -      hash=$(nix hash file --type sha256 --base32 --sri $tmp)
> -      sed -i -e "s|${mktplcRef.hash}|$hash|" -e "s|${mktplcRef.version}|$version|" pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix
> -    fi
> -  '';
> +  passthru.updateScript = vscode-extensions-update-script { extraArgs = [ "--pre-release" ]; };

Why enabling `--pre-release` ? Isn't it a bit dangerous since we want a good compatibility with the current vscode version ?
