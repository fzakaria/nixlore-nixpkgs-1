From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: fix issues when using `--target-host`
Date: Sat, 30 Dec 2023 09:58:52 +0000
Message-ID: <277642.rc1438538555@nixpkgs.nixlore.dev>
In-Reply-To: <277642.patch.cd610942344d@nixpkgs.nixlore.dev>
References: <277642@nixpkgs.nixlore.dev> <277642.patch.cd610942344d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277642#discussion_r1438538555
X-GitHub-Login: roberth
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

This seems to rely on a coincidence that `maybeSudo` gets pasted onto some other command consistently.
Please don't do that.
