From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Tue, 06 Aug 2024 22:38:03 +0000
Message-ID: <318614.rc1706183135@nixpkgs.nixlore.dev>
In-Reply-To: <318614.rc1706125787@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev> <318614.rc1706125787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#discussion_r1706183135
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -334,36 +334,57 @@ appendToVar() {
> [...]
> +            -A*)
> +                echo "concatStringsSep(): ERROR: trying to use concatStringsSep on an associative array." >&2
> +                return 1 ;;
> +            -a*)
> +                local IFS="$sep"
> +                echo -n "${nameref[*]}" ;;
> +            *)
> +                echo -n "${nameref// /${sep}}" ;;

This seems to be only used in Meson’s setup hook that used to split on `" "`. Probably makes sense to use `IFS` here instead.

That said, `${sep}` should be quoted (see `patsub_replacement` examples in https://www.gnu.org/software/bash/manual/html_node/Shell-Parameter-Expansion.html).
