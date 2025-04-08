From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Tue, 08 Apr 2025 16:01:09 +0000
Message-ID: <385960.rc2033532128@nixpkgs.nixlore.dev>
In-Reply-To: <385960.r2750516595@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev> <385960.r2750516595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2033532128
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/arrayUtilities/mapIsSubmap/mapIsSubmap.bash b/pkgs/build-support/setup-hooks/arrayUtilities/mapIsSubmap/mapIsSubmap.bash
> @@ -0,0 +1,37 @@
> [...]
> +  if ! isDeclaredMap "${!supermapRef}"; then
> +    nixErrorLog "second arugment supermapRef must be an associative array reference"
> +    exit 1
> +  fi
> +
> +  local subMapKey
> +  for subMapKey in "${!submapRef[@]}"; do
> +    [[ ${submapRef["$subMapKey"]} != "${supermapRef["$subMapKey"]}" ]] && return 1

I'm rusty on my `[[` semantics: does quoting the right-hand side differentiate between `subMapKey` being in the map and its value being the empty string, from it not being in the map?
