From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ouch: disable unrar by default
Date: Wed, 11 Jun 2025 12:07:00 +0000
Message-ID: <415776.rc2139965477@nixpkgs.nixlore.dev>
In-Reply-To: <415776.rc2139820499@nixpkgs.nixlore.dev>
References: <415776@nixpkgs.nixlore.dev> <415776.rc2139820499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415776#discussion_r2139965477
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/ouch/package.nix b/pkgs/by-name/ou/ouch/package.nix
> @@ -57,7 +71,7 @@ rustPlatform.buildRustPackage rec {
>      description = "Command-line utility for easily compressing and decompressing files and directories";
>      homepage = "https://github.com/ouch-org/ouch";
>      changelog = "https://github.com/ouch-org/ouch/blob/${version}/CHANGELOG.md";
> -    license = lib.licenses.mit;
> +    license = with lib.licenses; [ mit ] ++ lib.optionals enableUnfree [ unfree ];

I followed 7zz https://github.com/NixOS/nixpkgs/blob/fd2e9003eaaf9c247d5ff0ee9da1842c5d82805b/pkgs/by-name/_7/_7zz/package.nix#L136. I guess that should also be changed to unfreeRedistributable?
