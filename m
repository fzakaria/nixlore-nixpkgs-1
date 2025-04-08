From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Tue, 08 Apr 2025 18:40:42 +0000
Message-ID: <385960.rc2033831978@nixpkgs.nixlore.dev>
In-Reply-To: <385960.rc2033532128@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev> <385960.rc2033532128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2033831978
X-GitHub-Login: ConnorBaker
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

Bash will perform expansion and globbing on the right side, so we need to quote to prevent it from doing that. It doesn't do that on the left side.

As for the keys, there's no need to quote them, so I fixed that in the latest. Additionally I made use `occursInMapKeys`, so I'm more confident about the implementation.
