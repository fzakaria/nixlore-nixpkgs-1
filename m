From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] playwright-test 1.47.0 -> 1.47.2 plus update script
Date: Tue, 01 Oct 2024 06:02:31 +0000
Message-ID: <343383.rc1782160885@nixpkgs.nixlore.dev>
In-Reply-To: <343383.patch.4ea2fb959731@nixpkgs.nixlore.dev>
References: <343383@nixpkgs.nixlore.dev> <343383.patch.4ea2fb959731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343383#discussion_r1782160885
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/update.sh b/pkgs/development/python-modules/playwright/update.sh
> @@ -4,16 +4,29 @@ set -euo pipefail
> [...]
> +
> +# Find the latest driver version that matches the major.minor of playwright-python
> +driver_version=$(echo "$all_driver_versions" | grep "^${python_major_minor}" | sort -V | tail -n 1)
> +
> +# Fallback to the latest version if no match is found (optional)
> +if [[ -z "$driver_version" ]]; then
> +  driver_version=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s https://api.github.com/repos/microsoft/playwright/releases/latest | jq -r '.tag_name | sub("^v"; "")')
> +fi

fallback to driver version in setup.py
