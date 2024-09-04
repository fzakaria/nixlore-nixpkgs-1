From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] initrd: use the new tmpfiles options to create tmpfiles config
Date: Wed, 04 Sep 2024 16:48:17 +0000
Message-ID: <339503.rc1744120888@nixpkgs.nixlore.dev>
In-Reply-To: <339503.patch.6ccc6bf4d2a6@nixpkgs.nixlore.dev>
References: <339503@nixpkgs.nixlore.dev> <339503.patch.6ccc6bf4d2a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339503#discussion_r1744120888
X-GitHub-Login: ElvishJerricco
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

We don't usually worry too much about eval performance, but this is very inefficient :P It should probably be more like `lib.filter (...) (builtins.attrNames config.boot.initrd.systemd.contents)`.

Also, it's technically more correct to filter based on `boot.initrd.systemd.storePaths.*.target`. Since the sytsemd 256 update, `contents` is just a convenience wrapper around `storePaths` that automatically sets `target`, while `storePaths = ["${foo}"];` gets coerced to `storePaths = [{ source = "${foo}"; target = null ; }];`
