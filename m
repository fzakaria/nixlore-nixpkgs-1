From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: enable sigstop in editline to allow suspending repl with Ctrl+Z
Date: Fri, 01 Nov 2024 12:02:04 +0000
Message-ID: <277195.rc1825743435@nixpkgs.nixlore.dev>
In-Reply-To: <277195.patch.73626b0ee1f0@nixpkgs.nixlore.dev>
References: <277195@nixpkgs.nixlore.dev> <277195.patch.73626b0ee1f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277195#discussion_r1825743435
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
> @@ -68,6 +68,10 @@ in
>    # passthru tests
>  , pkgsi686Linux
>  }: let
> +editline_sigstop = editline.overrideAttrs (old: {
> +  # enable SIGSTOP (needed to allow the use of Ctrl+Z in REPL)
> +  configureFlags = old.configureFlags or [] ++ [ "--enable-sigstop" ];
> +});

This was done globally in #314657
