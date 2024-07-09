From: "spk" <spk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformsh: add updateScript
Date: Tue, 09 Jul 2024 13:31:51 +0000
Message-ID: <317185.rc1670539290@nixpkgs.nixlore.dev>
In-Reply-To: <317185.rc1638809522@nixpkgs.nixlore.dev>
References: <317185@nixpkgs.nixlore.dev> <317185.rc1638809522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317185#discussion_r1670539290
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

is it the preferred way to do those auto-updates? can we go with the current solution since I've already put some effort implementing it?
