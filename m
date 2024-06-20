From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformsh: add updateScript
Date: Thu, 20 Jun 2024 12:06:15 +0000
Message-ID: <317185.rc1647469356@nixpkgs.nixlore.dev>
In-Reply-To: <317185.rc1638809522@nixpkgs.nixlore.dev>
References: <317185@nixpkgs.nixlore.dev> <317185.rc1638809522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317185#discussion_r1647469356
X-GitHub-Login: jtojnar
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

> (there's `--system`, but it fails if you call it multiple times)

`--system` does not work as one would expect – it should really be removed. Typically, this is implemented by moving the sources to `passthru.sources` attribute and then looping `update-source-version` over the items ([example](https://github.com/NixOS/nixpkgs/blob/3d37622cffe5ee2f30a624087830374af8fe33f8/pkgs/applications/networking/browsers/palemoon/bin.nix#L186-L188)). Running it multiple times is now supported: https://github.com/NixOS/nixpkgs/pull/318589
