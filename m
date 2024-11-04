From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/activation-script: Make `installBootLoader` default a script
Date: Mon, 04 Nov 2024 02:08:48 +0000
Message-ID: <353543.rc1827127294@nixpkgs.nixlore.dev>
In-Reply-To: <353543.rc1827124082@nixpkgs.nixlore.dev>
References: <353543@nixpkgs.nixlore.dev> <353543.rc1827124082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353543#discussion_r1827127294
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
> @@ -208,7 +208,15 @@ in
> [...]
>        #             go to `true` instead of `echo`, hiding the useless path
>        #             from the log.
> -      default = "echo 'Warning: do not know how to make this configuration bootable; please enable a boot loader.' 1>&2; true";
> +      default =
> +        pkgs.writeShellScript
> +          "no-bootloader"
> +          "echo 'Warning: do not know how to make this configuration bootable; please enable a boot loader.' 1>&2";
> +      defaultText = ''

I was actually doing this indentation specifically to avoid having to escape 2x single quotes in the defaultText :P but sure
