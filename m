From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mihomo-party: 1.4.5 -> 1.5.12
Date: Tue, 12 Nov 2024 17:29:32 +0000
Message-ID: <354854.rc1838508867@nixpkgs.nixlore.dev>
In-Reply-To: <354854.patch.284f1370b8d5@nixpkgs.nixlore.dev>
References: <354854@nixpkgs.nixlore.dev> <354854.patch.284f1370b8d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354854#discussion_r1838508867
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mihomo-party/update.sh b/pkgs/by-name/mi/mihomo-party/update.sh
> @@ -0,0 +1,23 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p bash nixVersions.latest curl coreutils jq common-updater-scripts
> +
> +latestTag=$(curl https://api.github.com/repos/mihomo-party-org/mihomo-party/releases/latest | jq -r ".tag_name")

```suggestion
latestTag=$(curl -s ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} https://api.github.com/repos/mihomo-party-org/mihomo-party/releases/latest | jq -r ".tag_name")
```
