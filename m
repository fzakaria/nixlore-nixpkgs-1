From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] q2pro: 3510 -> 0-unstable-2025-01-02
Date: Sat, 23 Nov 2024 21:03:40 +0000
Message-ID: <357496.rc1855268612@nixpkgs.nixlore.dev>
In-Reply-To: <357496.patch.410c4e0f0315@nixpkgs.nixlore.dev>
References: <357496@nixpkgs.nixlore.dev> <357496.patch.410c4e0f0315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357496#discussion_r1855268612
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/q2/q2pro/update.sh b/pkgs/by-name/q2/q2pro/update.sh
> @@ -0,0 +1,31 @@
> [...]
> +update-source-version "$attr" "$version" --rev="${rev}" --file="${nixFile}"
> +
> +oldSourceDate=$(nix eval -f "$nixpkgsRoot/default.nix" "$attr.SOURCE_DATE_EPOCH")
> +if [ "$oldSourceDate" != "$sourceDate" ]; then
> +    sed -i -re "/\bSOURCE_DATE_EPOCH\b\s*=/ s|$oldSourceDate|$sourceDate|" "$nixFile"
> +else
> +    echo "SOURCE_DATE_EPOCH is already up to date"
> +fi

Could be removed if it were added to `update-source-version` https://github.com/NixOS/nixpkgs/pull/358569
