From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] installShellFiles: rework and add installBin function
Date: Wed, 14 Aug 2024 22:17:37 +0000
Message-ID: <332612.rc1717608957@nixpkgs.nixlore.dev>
In-Reply-To: <332612.patch.bb5aa086d69b@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev> <332612.patch.bb5aa086d69b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612#discussion_r1717608957
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installShellFiles/setup-hook.sh b/pkgs/by-name/in/installShellFiles/setup-hook.sh
> @@ -188,7 +186,7 @@ installShellCompletion() {
>              zsh) outName=_$cmdname;;
>              *)
>                  # Our list of shells is out of sync with the flags we accept or extensions we detect.
> -                echo 'installShellCompletion: internal error' >&2
> +                nixErrorLog '${FUNCNAME[0]}: internal error'

`'` means no expansion; I think you mean `"`
