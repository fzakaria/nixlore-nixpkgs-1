From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Sat, 03 Jan 2026 04:19:13 +0000
Message-ID: <423945.rc2658704346@nixpkgs.nixlore.dev>
In-Reply-To: <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2658704346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/update.nix b/pkgs/by-name/re/regina-normal/update.nix
> @@ -0,0 +1,55 @@
> [...]
> +      nix
> +      common-updater-scripts
> +    ]
> +  }"
> +  set -euo pipefail
> +
> +  old_version=$1
> +  tag_name=$(curl --silent --show-error ${url} | jq -r '.tag_name')

This must optionally take a GITHUB_TOKEN to bypass the standard low rate limit.
