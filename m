From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clouddrive2: init at 0.7.21
Date: Fri, 18 Oct 2024 14:31:28 +0000
Message-ID: <349204.rc1806607567@nixpkgs.nixlore.dev>
In-Reply-To: <349204.patch.adef663e98d5@nixpkgs.nixlore.dev>
References: <349204@nixpkgs.nixlore.dev> <349204.patch.adef663e98d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349204#discussion_r1806607567
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clouddrive2/update.sh b/pkgs/by-name/cl/clouddrive2/update.sh
> @@ -0,0 +1,25 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p bash curl coreutils jq common-updater-scripts
> +
> +latestTag=$(curl -sSfL https://api.github.com/repos/cloud-fs/cloud-fs.github.io/releases/latest | jq -r ".tag_name")

```suggestion
latestTag=$(curl -sSfL ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} https://api.github.com/repos/cloud-fs/cloud-fs.github.io/releases/latest | jq -r ".tag_name")
```
