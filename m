From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformsh: add updateScript
Date: Thu, 13 Jun 2024 20:03:53 +0000
Message-ID: <317185.rc1638811041@nixpkgs.nixlore.dev>
In-Reply-To: <317185.patch.9c5852513f21@nixpkgs.nixlore.dev>
References: <317185@nixpkgs.nixlore.dev> <317185.patch.9c5852513f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317185#discussion_r1638811041
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/platformsh/update.sh b/pkgs/by-name/pl/platformsh/update.sh
> @@ -0,0 +1,16 @@
> [...]
> +version=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
> +    curl -s https://api.github.com/repos/platformsh/cli/releases/latest | jq -e -r ".tag_name")
> +old_version=$(nix-instantiate --eval -A platformsh.version | jq -e -r)
> +
> +if [[ $version == "$old_version" ]]; then
> +    echo "New version same as old version, nothing to do." >&2
> +    exit 0
> +fi

With the JSON approach mentioned above, this shouldn't be necessary anymore.
