From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnucash: 5.4 -> 5.5
Date: Sat, 30 Dec 2023 09:34:08 +0000
Message-ID: <275378.rc1438530446@nixpkgs.nixlore.dev>
In-Reply-To: <275378.patch.5e2080f83221@nixpkgs.nixlore.dev>
References: <275378@nixpkgs.nixlore.dev> <275378.patch.5e2080f83221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275378#discussion_r1438530446
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/update.sh b/pkgs/applications/office/gnucash/update.sh
> @@ -0,0 +1,24 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i bash -p curl jq nix-prefetch-github
> +
> +set -euo pipefail
> +
> +latest_version=$(curl -s https://api.github.com/repos/Gnucash/gnucash/releases/latest | jq -r '.tag_name')

Alternative to consider: `latest_version` and the source download link are also available on the gnucash.org homepage.  Getting them from there avoids making assumptions that GnuCash will continue to use GitHub for hosting (in fact, the homepage source link goes to sourceforge), trading that for assumptions about the html structure of that web page.  I don't feel strongly about either option being better, just pointing out the possible alternative:

    homepage=$(mktemp)
    curl --fail https://gnucash.org/ >| "$homepage"
    latest_version=$(xmllint --html --xpath 'substring-after(//h2[@id="dwnld-box"]/text(), "Download GnuCash ")' "$homepage")
    src_url=$(xmllint --html --xpath 'string(//div[@class="download"]//a[text() = "Source code"]/@href)' "$homepage")

I don't see a link to the docs sources on the homepage though, so that's an argument for keeping this as-is.
