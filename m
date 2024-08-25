From: "Andy3153" <Andy3153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filesystems: fix values with spaces or tabs in their name
Date: Sun, 25 Aug 2024 16:05:49 +0000
Message-ID: <336817.rc1730387848@nixpkgs.nixlore.dev>
In-Reply-To: <336817.rc1730357462@nixpkgs.nixlore.dev>
References: <336817@nixpkgs.nixlore.dev> <336817.rc1730357462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336817#discussion_r1730387848
X-GitHub-Login: Andy3153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -186,7 +186,7 @@ let
>        isBindMount = fs: builtins.elem "bind" fs.options;
>        skipCheck = fs: fs.noCheck || fs.device == "none" || builtins.elem fs.fsType fsToSkipCheck || isBindMount fs;
>        # https://wiki.archlinux.org/index.php/fstab#Filepath_spaces
> -      escape = string: builtins.replaceStrings [ " " "\t" ] [ "\\040" "\\011" ] string;
> +      escape = string: builtins.replaceStrings [ " " "\t" ] [ "\\x20" "\\011" ] string;

I mean I can convert that value from octal to hex too, and it would at least look more consistent in the `escape` function.

But to be fair, the `escape` function is used to escape space and tab chars in the `device`, `label`, `mountPoint` and `options` options and I can't really even see where someone would use a tab in these places

EDIT: I just went and did it. It looked stupid to have one value be in octal and the other in hex
