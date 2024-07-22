From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ngrok: 3.10.1 -> 3.13.0
Date: Mon, 22 Jul 2024 07:21:47 +0000
Message-ID: <328897.rc1686083182@nixpkgs.nixlore.dev>
In-Reply-To: <328897.rc1685794186@nixpkgs.nixlore.dev>
References: <328897@nixpkgs.nixlore.dev> <328897.rc1685794186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328897#discussion_r1686083182
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ng/ngrok/update.sh b/pkgs/by-name/ng/ngrok/update.sh
> @@ -31,4 +31,4 @@ get_download_info() {
>      get_download_info darwin amd64
>      get_download_info darwin arm64
>  ) | jq --slurp 'map ({ (.sys): . }) | add' \
> -    > pkgs/tools/networking/ngrok/versions.json
> +    > pkgs/by-name/ng/ngrok/versions.json

Good point. Quite a few update.sh files already use this, so I opted for `cd "$(dirname "${BASH_SOURCE[0]}")"`.
