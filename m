From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/generic/setup.sh: lint with ShellCheck
Date: Mon, 28 Oct 2024 13:26:43 +0000
Message-ID: <351849.rc1819056462@nixpkgs.nixlore.dev>
In-Reply-To: <351849.rc1818989972@nixpkgs.nixlore.dev>
References: <351849@nixpkgs.nixlore.dev> <351849.rc1818989972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351849#discussion_r1819056462
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -396,7 +397,7 @@ concatTo() {
>      for arg in "$@"; do
>          IFS="=" read -r name default <<< "$arg"
>          local -n nameref="$name"
> -        if [[ ! -n "${nameref[@]}" && -n "$default" ]]; then
> +        if [[ -z "${nameref[*]-}" && -n "${default-}" ]]; then

They allow undefined variables to be treated as if their value were empty.

Maybe I should remove them, as it changes the implementation.
