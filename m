From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacsPackages: clean the bulk-updating scripts
Date: Tue, 04 Mar 2025 03:12:42 +0000
Message-ID: <351056.rc1978537835@nixpkgs.nixlore.dev>
In-Reply-To: <351056@nixpkgs.nixlore.dev>
References: <351056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351056#discussion_r1978537835
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-scripts-library.sh b/pkgs/applications/editors/emacs/elisp-packages/update-scripts-library.sh
> @@ -0,0 +1,112 @@
> [...]
> +        if [[ "$(jq "has(\"${ARCHIVE_NAME}\")" ${JSON_ARCHIVE_TABLE})" == "false" ]]; then
> +            echo "${FUNCNAME[0]}: unknown package archive: ${ARCHIVE_NAME}"
> +            return 1
> +        else
> +            ARCHIVE_LIST+=( "${ARCHIVE_NAME}" )
> +        fi
> +        shift
> +    done



Move this into a function to avoid repetition.
