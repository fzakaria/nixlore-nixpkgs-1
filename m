From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: init at 4.0.2
Date: Mon, 30 Sep 2024 18:40:32 +0000
Message-ID: <339059.rc1781590658@nixpkgs.nixlore.dev>
In-Reply-To: <339059.patch.fcea60c49c23@nixpkgs.nixlore.dev>
References: <339059@nixpkgs.nixlore.dev> <339059.patch.fcea60c49c23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339059#discussion_r1781590658
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-auth/update.sh b/pkgs/by-name/en/ente-auth/update.sh
> @@ -0,0 +1,22 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl gojq nix-prefetch-github common-updater-scripts
> +
> +set -eou pipefail
> +pkg_dir="$(dirname "$0")"
> +
> +version="$(curl --silent "https://api.github.com/repos/ente-io/ente/releases" | gojq 'map(select(.draft == false and .prerelease == false and (.tag_name | startswith("auth-v")))) | first | .tag_name' --raw-output)"
> +

I think we shouldn't write to files if the version didn't change. Maybe compare with `UPDATE_NIX_OLD_VERSION` here?
But I found enough update scripts without so I approve with or without.
