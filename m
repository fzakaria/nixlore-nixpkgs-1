From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 22:08:25 +0000
Message-ID: <346043.rc1786893416@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786195482@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786195482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786893416
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/scripts/get-sdks-from-catalog.sh b/pkgs/by-name/ap/apple-sdk/scripts/get-sdks-from-catalog.sh
> @@ -0,0 +1,48 @@
> [...]
> +
> +set -eu -o pipefail
> +
> +catalog=${1-}
> +
> +if [ -z "$catalog" ]; then
> +    echo "usage: get-sdks-from-catalog.sh: <catalog>"
> +    echo " <catalog>   Apple software update catalog (may be gzipped)" >&2

Older ones seem to be uncompressed. Newer ones are usually gzipped. I use [this gist][1] as my source.

[1]: https://gist.github.com/meyer/b14c87d162366f0428a99cd2ff0d0b8b
