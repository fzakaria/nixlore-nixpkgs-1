From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix update script to use highest stable version
Date: Thu, 25 Apr 2024 14:27:44 +0000
Message-ID: <306284.rc1579575969@nixpkgs.nixlore.dev>
In-Reply-To: <306284.patch.2476a5f374e8@nixpkgs.nixlore.dev>
References: <306284@nixpkgs.nixlore.dev> <306284.patch.2476a5f374e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306284#discussion_r1579575969
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/coder/update.sh b/pkgs/development/tools/coder/update.sh
> @@ -5,9 +5,9 @@ set -eu -o pipefail
>  
>  cd "$(dirname "${BASH_SOURCE[0]}")"
>  
> -# Fetch the latest stable version
> -LATEST_STABLE_TAG=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} --silent https://api.github.com/repos/coder/coder/releases/latest | jq -r '.tag_name')
> -LATEST_STABLE_VERSION=$(echo ${LATEST_STABLE_TAG} | sed 's/^v//')
> +# Fetch the latest stable version. We have to sort by the highest
> +# version because we may release patches for older versions.

```suggestion
```
The code is self-explanatory.

Where is the GITHUB_TOKEN? As the bot does far too many requests, it may fail silently. It is safer to include it.
