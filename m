From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Added update script
Date: Mon, 11 Dec 2023 11:46:48 +0000
Message-ID: <272645.rc1422352171@nixpkgs.nixlore.dev>
In-Reply-To: <272645.rc1422278107@nixpkgs.nixlore.dev>
References: <272645@nixpkgs.nixlore.dev> <272645.rc1422278107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272645#discussion_r1422352171
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/update.sh b/pkgs/applications/networking/instant-messengers/signal-desktop/update.sh
> @@ -0,0 +1,35 @@
> [...]
> +
> +set -ex
> +
> +SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
> +
> +case "$UPDATE_NIX_ATTR_PATH" in
> +  signal-desktop)
> +    latestTag=$(curl https://api.github.com/repos/signalapp/Signal-Desktop/releases/latest | jq -r ".tag_name")

fixed
