From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: add an option to ignore warnings
Date: Thu, 09 May 2024 21:56:31 +0000
Message-ID: <310199.rc1596026718@nixpkgs.nixlore.dev>
In-Reply-To: <310199.rc1594690797@nixpkgs.nixlore.dev>
References: <310199@nixpkgs.nixlore.dev> <310199.rc1594690797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310199#discussion_r1596026718
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -33,13 +33,26 @@ let
>      }
>      trap on_exit EXIT
>  
> +    borgWrapper () {
> +      set +e
> +      borg "$@"
> +      local result=$?
> +      set -e

thanks that works. I changed the PR in favor of this idiom.
