From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pkgs/top-level/config.nix: nixfmt, declare options
Date: Sun, 04 Aug 2024 02:35:31 +0000
Message-ID: <330753.rc1702981673@nixpkgs.nixlore.dev>
In-Reply-To: <330753.rc1700719196@nixpkgs.nixlore.dev>
References: <330753@nixpkgs.nixlore.dev> <330753.rc1700719196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330753#discussion_r1702981673
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -55,7 +55,7 @@ let
>      envVar = builtins.getEnv "NIXPKGS_ALLOW_NONSOURCE";
>    in if envVar != ""
>       then envVar != "0"
> -     else config.allowNonSource or true;
> +     else config.allowNonSource;

yeah, there are many inconsistencies in both the API and the impl. I'd eventually like to converge them, but for now I wanted to preserve the behaviour as a first phase.
