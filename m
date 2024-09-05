From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] initrd: use the new tmpfiles options to create tmpfiles config
Date: Thu, 05 Sep 2024 07:45:19 +0000
Message-ID: <339503.rc1744975054@nixpkgs.nixlore.dev>
In-Reply-To: <339503.rc1744120888@nixpkgs.nixlore.dev>
References: <339503@nixpkgs.nixlore.dev> <339503.rc1744120888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339503#discussion_r1744975054
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
> @@ -163,6 +163,19 @@ in
>    };
>  
>    config = {
> +    warnings =
> +      let
> +        paths = lib.foldlAttrs (warnings: path: _:
> +          warnings ++ lib.optional (lib.hasPrefix "/etc/tmpfiles.d/" path) path
> +        ) [] config.boot.initrd.systemd.contents;

Right, I had a more complicated expression at first while figuring out the structure of the options and then I missed that the fold was not needed anymore, thanks for catching this!

I updated it now and also changed it to use `storePaths`.
