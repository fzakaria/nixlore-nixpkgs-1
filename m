From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 13:10:01 +0000
Message-ID: <346043.rc1786197903@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.556790248f75@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.556790248f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786197903
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/scripts/get-sdks-from-catalog.sh b/pkgs/by-name/ap/apple-sdk/scripts/get-sdks-from-catalog.sh
> @@ -0,0 +1,48 @@
> [...]
> +if [[ "$(file "$catalog")" =~ gzip ]]; then
> +    gzcat "$catalog" > "$plist"
> +else
> +    cp --reflink=auto "$catalog" "$plist"
> +fi
> +
> +# Grab all SDK packages from the catalog
> +declare -A package_list="(

This masks the return code of `jq`; see https://www.shellcheck.net/wiki/SC2155. Not sure if that’s an issue.

I would personally find this less confusing if the `$(…)` was quoted rather than the entire `(…)`.
