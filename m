From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala: avoid duplicating compiler args
Date: Fri, 12 Jul 2024 16:42:54 +0000
Message-ID: <301634.rc1676188237@nixpkgs.nixlore.dev>
In-Reply-To: <301634.patch.0671103759a4@nixpkgs.nixlore.dev>
References: <301634@nixpkgs.nixlore.dev> <301634.patch.0671103759a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301634#discussion_r1676188237
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -334,6 +334,35 @@ appendToVar() {
> [...]
> +        fi
> +    fi
> +
> +    shift
> +
> +    # If the variable already contains the flag, we don't add it again
> +    if [[ "${_nameref[*]}" =~ ^(.* )*"${*}"( .*)*$ ]]; then
> +        echo "${_nameref}"

What is this for?
