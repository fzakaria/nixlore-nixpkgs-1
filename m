From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud{28,29}Packages: update; revamp generation script
Date: Sat, 20 Jul 2024 10:23:25 +0000
Message-ID: <326947.rc1685367086@nixpkgs.nixlore.dev>
In-Reply-To: <326947.patch.4349a61a715b@nixpkgs.nixlore.dev>
References: <326947@nixpkgs.nixlore.dev> <326947.patch.4349a61a715b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326947#discussion_r1685367086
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

This raises
```
[…]
++ jq -r .hash                                                                                                                                                                                    
++ nix store prefetch-file --json --hash-type sha256 --unpack https://github.com/nextcloud/bookmarks/releases/download/v14.2.2/bookmarks-14.2.2.tar.gz                                            
error: unrecognised flag '--unpack' 
```
when I try to run the generation script. How does this work? My nix version is `nix (Nix) 2.18.4
`.
