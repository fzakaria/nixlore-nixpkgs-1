From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ps3-disc-dumper: 3.2.3 -> 4.2.5, .NET 6 -> 9
Date: Tue, 10 Dec 2024 18:04:30 +0000
Message-ID: <361506.rc1878576319@nixpkgs.nixlore.dev>
In-Reply-To: <361506.patch.540c7a13c20b@nixpkgs.nixlore.dev>
References: <361506@nixpkgs.nixlore.dev> <361506.patch.540c7a13c20b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361506#discussion_r1878576319
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/ps3-disc-dumper/update.sh b/pkgs/by-name/ps/ps3-disc-dumper/update.sh
> @@ -0,0 +1,19 @@
> [...]
> +new_version="$(curl -s "https://api.github.com/repos/13xforever/ps3-disc-dumper/releases?per_page=1" | jq -r '.[0].tag_name | ltrimstr("v")')"
> +old_version="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./package.nix)"
> +if [[ "$new_version" == "$old_version" ]]; then
> +    echo "Up to date"
> +    exit 0
> +fi
> +
> +cd ../../../..

nit: I'd recommend using `pushd` and `popd` instead of depending on the location of the file in nixpkgs.
