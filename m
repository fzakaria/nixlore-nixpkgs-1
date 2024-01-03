From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: fix issues when using `--target-host`
Date: Wed, 03 Jan 2024 11:07:29 +0000
Message-ID: <277642.rc1440329116@nixpkgs.nixlore.dev>
In-Reply-To: <277642.rc1438538555@nixpkgs.nixlore.dev>
References: <277642@nixpkgs.nixlore.dev> <277642.rc1438538555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277642#discussion_r1440329116
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -157,8 +161,14 @@ while [ "$#" -gt 0 ]; do
> [...]
> +sudoCommand=(sudo --preserve-env="$preservedSudoVars" --)
> +
> +if [[ -n "$SUDO_USER" ]]; then
> +    maybeSudo=("${sudoCommand[@]}")
> +fi
> +
> +if [[ -n "$remoteSudoAlways" ]]; then
> +    maybeSudo=(-t "${sudoComand[@]}")

I've changed it to always use `-t` with `ssh` as a PTY may also be necessary with non-`sudo` commands e.g. connecting for the first time and SSH asking if you want to trust an unknown host
