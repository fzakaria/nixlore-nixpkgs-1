From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/generic/setup.sh: lint with ShellCheck
Date: Mon, 28 Oct 2024 13:20:19 +0000
Message-ID: <351849.rc1819046638@nixpkgs.nixlore.dev>
In-Reply-To: <351849.patch.34ebbd650cba@nixpkgs.nixlore.dev>
References: <351849@nixpkgs.nixlore.dev> <351849.patch.34ebbd650cba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351849#discussion_r1819046638
X-GitHub-Login: wolfgangwalther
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

We gotta be careful here, there was quite some discussion in #335666 around this part. Is this 100% the same as before?
