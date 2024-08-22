From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loopwm: added updateScript
Date: Thu, 22 Aug 2024 06:58:00 +0000
Message-ID: <334081.rc1726461032@nixpkgs.nixlore.dev>
In-Reply-To: <334081.patch.5d5a33a8e3c8@nixpkgs.nixlore.dev>
References: <334081@nixpkgs.nixlore.dev> <334081.patch.5d5a33a8e3c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334081#discussion_r1726461032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/loopwm/update.sh b/pkgs/by-name/lo/loopwm/update.sh
> @@ -0,0 +1,43 @@
> [...]
> +    # $1: file
> +    # $2: new version
> +    sed -i "s#version = \".*\";#version = \"$2\";#g" "$1"
> +}
> +
> +LOOPWM_DARWIN_HASH="$(get_hash "https://github.com/MrKai77/Loop/releases/download/${LOOPWM_LATEST_VER}/Loop.zip")"
> +
> +replace_hash_in_file "$PACKAGE_NIX" "$LOOPWM_DARWIN_HASH"

We don't need to complicate things, we can just inline this and short the script with it
