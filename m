From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] playwright-test 1.47.0 -> 1.47.2 plus update script
Date: Tue, 01 Oct 2024 06:02:13 +0000
Message-ID: <343383.rc1782160558@nixpkgs.nixlore.dev>
In-Reply-To: <343383.patch.4ea2fb959731@nixpkgs.nixlore.dev>
References: <343383@nixpkgs.nixlore.dev> <343383.patch.4ea2fb959731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343383#discussion_r1782160558
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/update.sh b/pkgs/development/python-modules/playwright/update.sh
> @@ -4,16 +4,29 @@ set -euo pipefail
> [...]
>  root="$(dirname "$(readlink -f "$0")")"
>  
> -version=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s https://api.github.com/repos/microsoft/playwright-python/releases/latest | jq -r '.tag_name | sub("^v"; "")')
> -# Most of the time, this should be the latest stable release of the Node-based
> -# Playwright version, but that isn't a guarantee, so this needs to be specified
> -# as well:
> -setup_py_url="https://github.com/microsoft/playwright-python/raw/v${version}/setup.py"
> -driver_version=$(curl -Ls "$setup_py_url" | grep '^driver_version =' | grep -Eo '[0-9]+\.[0-9]+\.[0-9]+')

you should take driver version from setup.py

https://github.com/microsoft/playwright-python/blob/d9cdfbb1e178b6770625e9f857139aff77516af0/setup.py#L33
