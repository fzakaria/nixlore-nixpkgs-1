From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] installShellFiles: rework and add installBin function
Date: Wed, 14 Aug 2024 01:50:12 +0000
Message-ID: <332612.rc1716207475@nixpkgs.nixlore.dev>
In-Reply-To: <332612.rc1715997166@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev> <332612.rc1715997166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612#discussion_r1716207475
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installShellFiles/setup-hook.sh b/pkgs/by-name/in/installShellFiles/setup-hook.sh
> @@ -233,3 +233,26 @@ installShellCompletion() {
> [...]
> +#
> +# Install each argument to $outputBin
> +installBin() {
> +    local path
> +    for path in "$@"; do
> +        if (( "${NIX_DEBUG:-0}" >= 1 )); then
> +            echo "installBin: installing $path"
> +        fi

Can I use `nixInfoLog` instead?
It does not look like a warning to me.
