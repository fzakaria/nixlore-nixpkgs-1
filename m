From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] vesktop: 1.5.3 -> 1.5.4, fix crashing when settings.json or state.json are read-only
Date: Fri, 27 Dec 2024 14:36:17 +0000
Message-ID: <368466.rc1898546576@nixpkgs.nixlore.dev>
In-Reply-To: <368466.patch.9d28801d4b94@nixpkgs.nixlore.dev>
References: <368466@nixpkgs.nixlore.dev> <368466.patch.9d28801d4b94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368466#discussion_r1898546576
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -69,11 +69,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      src = ./use_system_vencord.patch;
> -    });
> +    [
> +      ./disable_update_checking.patch
> +      ./fix_read_only_settings.patch
> +    ]
> +    ++ lib.optional withSystemVencord (
> +      replaceVars ./use_system_vencord.patch {

replaceVars is not in 24.11
