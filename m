From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lunar-client: migrate to by-name and add updateScript
Date: Mon, 06 Nov 2023 09:10:06 +0000
Message-ID: <263015.rc1382975932@nixpkgs.nixlore.dev>
In-Reply-To: <263015.patch.539466804b46@nixpkgs.nixlore.dev>
References: <263015@nixpkgs.nixlore.dev> <263015.patch.539466804b46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263015#discussion_r1382975932
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunar-client/update.sh b/pkgs/by-name/lu/lunar-client/update.sh
> @@ -0,0 +1,12 @@
> [...]
> +target="$(dirname "$(readlink -f "$0")")/package.nix"
> +host="https://launcherupdates.lunarclientcdn.com"
> +metadata=$(curl "$host/latest-linux.yml")
> +version=$(echo "$metadata" | yq .version -r)
> +sha512=$(echo "$metadata" | yq .sha512 -r)
> +
> +sed -i "s@version = .*;@version = \"$version\";@g" "$target"
> +sed -i "s@hash.* = .*;@hash = \"sha512-$sha512\";@g" "$target"

~~Concider looking into `common-updater-scripts` instead of using sed~~, EDIT: just read the review above.
