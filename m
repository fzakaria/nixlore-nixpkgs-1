From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud{28,29}Packages: update; revamp generation script
Date: Thu, 01 Aug 2024 10:34:21 +0000
Message-ID: <326947.rc1699922714@nixpkgs.nixlore.dev>
In-Reply-To: <326947.patch.4349a61a715b@nixpkgs.nixlore.dev>
References: <326947@nixpkgs.nixlore.dev> <326947.patch.4349a61a715b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326947#discussion_r1699922714
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/generate.sh b/pkgs/servers/nextcloud/packages/generate.sh
> @@ -8,7 +8,55 @@ set -x
> [...]
> +    # Add a starting bracket to the apps file for this version
> +    echo '{' >"$MAJOR_FILE".tmp
> +    for a in ${APPS//,/ }; do
> +        echo "Fetching $a"
> +        # Ensure the app exists in the file
> +        if [ "$(jq -r ".[] | select(.id == \"${a}\")" "$APPS_PER_VERSION")" != "" ]; then
> +            # Get all of our variables
> +            VERSION=$(jq -r ".[] | select(.id == \"${a}\") | .releases[0].version" "$APPS_PER_VERSION")

This just picks the first item in releases, which might not actually be the most recent version. See e.g. the calendar app.
