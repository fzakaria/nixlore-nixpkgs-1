From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud{28,29}Packages: update; revamp generation script
Date: Sun, 21 Jul 2024 05:54:03 +0000
Message-ID: <326947.rc1685652940@nixpkgs.nixlore.dev>
In-Reply-To: <326947.rc1685367086@nixpkgs.nixlore.dev>
References: <326947@nixpkgs.nixlore.dev> <326947.rc1685367086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326947#discussion_r1685652940
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/generate.sh b/pkgs/servers/nextcloud/packages/generate.sh
> @@ -8,7 +8,55 @@ set -x
> [...]
> +    for a in ${APPS//,/ }; do
> +        echo "Fetching $a"
> +        # Ensure the app exists in the file
> +        if [ "$(jq -r ".[] | select(.id == \"${a}\")" "$APPS_PER_VERSION")" != "" ]; then
> +            # Get all of our variables
> +            VERSION=$(jq -r ".[] | select(.id == \"${a}\") | .releases[0].version" "$APPS_PER_VERSION")
> +            URL=$(jq -r ".[] | select(.id == \"${a}\") | .releases[0].download" "$APPS_PER_VERSION")
> +            HASH=$(nix store prefetch-file --json --hash-type sha256 --unpack "$URL" | jq -r .hash)

FWIW I fixed this up locally by requiring `nixVersions.latest` in the `generate.sh` script.
