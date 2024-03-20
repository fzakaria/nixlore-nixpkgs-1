From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasticity: init at 1.4.15
Date: Wed, 20 Mar 2024 21:44:38 +0000
Message-ID: <291443.rc1532915941@nixpkgs.nixlore.dev>
In-Reply-To: <291443.rc1529392194@nixpkgs.nixlore.dev>
References: <291443@nixpkgs.nixlore.dev> <291443.rc1529392194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291443#discussion_r1532915941
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasticity/update.sh b/pkgs/by-name/pl/plasticity/update.sh
> @@ -0,0 +1,17 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq common-updater-scripts
> +#shellcheck shell=bash
> +
> +set -eu -o pipefail
> +
> +version=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \

Hey, what's that `fetch` command? I've never seen it before, how should I use it? Running 
```
version=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \                                             jq
    curl -s https://api.github.com/repos/nkallen/plasticity/releases/latest | jq -e -r ".tag_name | .[1:]"); echo $version
```

gives me `1.4.18`. I notice that in the url, you're using `/releases` instead of `releases/latest`. [Plasticity actually has a lot of versions](https://github.com/nkallen/plasticity/releases), but the stable one is tagged latest. 

Doing `nix-shell maintainers/scripts/update.nix --argstr package plasticity` seems to update it correctly on my end, but I think I'll keep it at the version it's at right now and let the updater bot update it automatically.
