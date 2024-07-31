From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Wed, 31 Jul 2024 07:21:59 +0000
Message-ID: <318614.rc1698025632@nixpkgs.nixlore.dev>
In-Reply-To: <318614.patch.64eaa6318185@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev> <318614.patch.64eaa6318185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#discussion_r1698025632
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -334,36 +334,44 @@ appendToVar() {
> [...]
>              local -n nameref="$name"
> -            case "$name" in
> -                *Array)
> -                    # shellcheck disable=SC2206
> -                    flagsArray+=( ${nameref+"${nameref[@]}"} ) ;;
> +            case "${type#* }" in
> +                -A*|-a*)
> +                    targetref+=( "${nameref[@]}" ) ;;

Maybe need to document and motivate what happens to associative arrays. If `nameref` is an associative array, this only adds the values? It's seemingly expected that `targetref` is not associative?
