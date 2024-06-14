From: "spk" <spk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformsh: add updateScript
Date: Fri, 14 Jun 2024 18:14:39 +0000
Message-ID: <317185.rc1640191287@nixpkgs.nixlore.dev>
In-Reply-To: <317185.rc1638809522@nixpkgs.nixlore.dev>
References: <317185@nixpkgs.nixlore.dev> <317185.rc1638809522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317185#discussion_r1640191287
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/platformsh/update.sh b/pkgs/by-name/pl/platformsh/update.sh
> @@ -0,0 +1,16 @@
> [...]
> +old_version=$(nix-instantiate --eval -A platformsh.version | jq -e -r)
> +
> +if [[ $version == "$old_version" ]]; then
> +    echo "New version same as old version, nothing to do." >&2
> +    exit 0
> +fi
> +
> +update-source-version platformsh "$version"

Got it thanks for the explanations, I though the update script was run on all architectures but look like I was wrong
