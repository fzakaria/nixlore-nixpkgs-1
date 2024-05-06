From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala: avoid duplicating compiler args
Date: Mon, 06 May 2024 12:05:52 +0000
Message-ID: <301634.rc1590925094@nixpkgs.nixlore.dev>
In-Reply-To: <301634.rc1577044466@nixpkgs.nixlore.dev>
References: <301634@nixpkgs.nixlore.dev> <301634.rc1577044466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301634#discussion_r1590925094
X-GitHub-Login: r-vdp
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

Right, good catch! I added a test case for this and updated the function to handle this correctly now.
