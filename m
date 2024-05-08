From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: add an option to ignore warnings
Date: Wed, 08 May 2024 21:09:54 +0000
Message-ID: <310199.rc1594690797@nixpkgs.nixlore.dev>
In-Reply-To: <310199.patch.00346bff2ba3@nixpkgs.nixlore.dev>
References: <310199@nixpkgs.nixlore.dev> <310199.patch.00346bff2ba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310199#discussion_r1594690797
X-GitHub-Login: bjornfor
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

I think `set` will affect the caller. Is there any downside to running it in a subshell?
