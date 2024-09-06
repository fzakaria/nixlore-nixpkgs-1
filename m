From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filesystems: fix values with spaces or tabs in their name
Date: Fri, 06 Sep 2024 11:12:24 +0000
Message-ID: <336817.rc1746948413@nixpkgs.nixlore.dev>
In-Reply-To: <336817.patch.8950469b9a9b@nixpkgs.nixlore.dev>
References: <336817@nixpkgs.nixlore.dev> <336817.patch.8950469b9a9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336817#discussion_r1746948413
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -186,7 +186,7 @@ let
>        isBindMount = fs: builtins.elem "bind" fs.options;
>        skipCheck = fs: fs.noCheck || fs.device == "none" || builtins.elem fs.fsType fsToSkipCheck || isBindMount fs;
>        # https://wiki.archlinux.org/index.php/fstab#Filepath_spaces
> -      escape = string: builtins.replaceStrings [ " " "\t" ] [ "\\040" "\\011" ] string;
> +      escape = string: builtins.replaceStrings [ " " "\t" ] [ "\\x20" "\\x9" ] string;

we have functions to make this generic, instead of a bespoke replace in `nixos/lib/utils.nix`.

see e.g. `escapeSystemdPath`.
