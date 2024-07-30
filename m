From: "spk" <spk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformsh: add updateScript
Date: Tue, 30 Jul 2024 14:10:23 +0000
Message-ID: <317185.rc1697037101@nixpkgs.nixlore.dev>
In-Reply-To: <317185.rc1638809522@nixpkgs.nixlore.dev>
References: <317185@nixpkgs.nixlore.dev> <317185.rc1638809522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317185#discussion_r1697037101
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

I've tried to setup the update-source-version but got an error with darwin `update-source-version: error: Couldn't locate old source hash 'sha256-G5/T6ZPcvC7dvw82p2CEMEOb7GCTyCAB8xJ2lxV2UXk=' (or it appeared more than once) in '/home/spk/dev/nixpkgs/pkgs/by-name/pl/platformsh/package.nix'!` I think its because its the same package for both x86-64 and aarch64, how can I resolve this?
