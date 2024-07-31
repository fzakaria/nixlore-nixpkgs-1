From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Wed, 31 Jul 2024 07:31:24 +0000
Message-ID: <318614.rc1698037724@nixpkgs.nixlore.dev>
In-Reply-To: <318614.patch.64eaa6318185@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev> <318614.patch.64eaa6318185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#discussion_r1698037724
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -334,36 +334,44 @@ appendToVar() {
> [...]
> +    local name="$2"
> +    local type oldifs
> +    if type=$(declare -p "$name" 2> /dev/null); then
> +        local -n nameref="$name"
> +        case "${type#* }" in
> +            -A*|-a*)
> +                oldifs="$IFS"; IFS="$sep"
> +                echo -n "${namref[*]}"

nameref
