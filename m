From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacsPackages: clean the bulk-updating scripts
Date: Tue, 04 Mar 2025 03:18:23 +0000
Message-ID: <351056.rc1978541195@nixpkgs.nixlore.dev>
In-Reply-To: <351056@nixpkgs.nixlore.dev>
References: <351056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351056#discussion_r1978541195
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-scripts-library.sh b/pkgs/applications/editors/emacs/elisp-packages/update-scripts-library.sh
> @@ -0,0 +1,112 @@
> [...]
> +
> +    pushd "${SCRIPT_DIR}" > /dev/null
> +    for ARCHIVE_NAME in "${ARCHIVE_LIST[@]}"; do
> +        ATTRIBUTE=$(jq --raw-output ".\"${ARCHIVE_NAME}\".nix_attribute" "${JSON_ARCHIVE_TABLE}")
> +        FILE=$(jq --raw-output ".\"${ARCHIVE_NAME}\".generated_file" "${JSON_ARCHIVE_TABLE}")
> +        if [[ "$(git diff --exit-code "${FILE}" > /dev/null)" == "0" ]]; then
> +            echo "${FUNCNAME[0]}: ${FILE}..."
> +            git commit -m "${ATTRIBUTE}: updated at $(date --iso)" -- "${FILE}"



I think "from overlay" is meaningful and should be kept.
