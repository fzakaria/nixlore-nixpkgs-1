From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Wed, 31 Jul 2024 22:10:45 +0000
Message-ID: <318614.rc1699158851@nixpkgs.nixlore.dev>
In-Reply-To: <318614.patch.64eaa6318185@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev> <318614.patch.64eaa6318185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#discussion_r1699158851
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -334,36 +334,49 @@ appendToVar() {
> [...]
>              local -n nameref="$name"
> -            case "$name" in
> -                *Array)
> -                    # shellcheck disable=SC2206
> -                    flagsArray+=( ${nameref+"${nameref[@]}"} ) ;;
> +            case "${type#* }" in
> +                # Deals with associative arrays by only taking the values,
> +                # because that's the most sensible thing to do. Letting it

Well that's the thing: from a glance, I'd think the sensible thing to do is to merge the associative arrays, given how generic the name is. I see how that's completely out of scope for the use-case, which tempts me to just prohibit the `-A` branch (make it fail) until we've figured out where it's useful. Otherwise someone will depend on the "discard the keys" behaviour and we'll be stuck with it
