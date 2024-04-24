From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala: avoid duplicating compiler args
Date: Wed, 24 Apr 2024 00:18:31 +0000
Message-ID: <301634.rc1577044466@nixpkgs.nixlore.dev>
In-Reply-To: <301634.patch.0671103759a4@nixpkgs.nixlore.dev>
References: <301634@nixpkgs.nixlore.dev> <301634.patch.0671103759a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301634#discussion_r1577044466
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -272,6 +272,34 @@ appendToVar() {
> [...]
> +            echo "addFlagTo(): ERROR: trying to use addFlagTo on an associative array." >&2
> +            return 1
> +        fi
> +    fi
> +
> +    shift
> +
> +    if [[ "${_nameref[*]}" != *"${*}"* ]]; then

This doesn’t appear to work if the flag is a substring of a flag. For example, adding `bar` to a variable containing `--with-bar` would fail.
