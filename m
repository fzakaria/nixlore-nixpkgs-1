From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 13:38:44 +0000
Message-ID: <346043.rc1786243679@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.51755b0c0088@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.51755b0c0088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786243679
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/add-darwin-ldflags-before.sh b/pkgs/build-support/bintools-wrapper/add-darwin-ldflags-before.sh
> @@ -79,3 +79,13 @@ if [ ! "$havePlatformVersionFlag" ]; then
> [...]
>      fi
>  fi
> +
> +mangleVarSingle DEVELOPER_DIR ${role_suffixes[@]+"${role_suffixes[@]}"}
> +
> +# Allow wrapped bintools to do something useful when no `DEVELOPER_DIR` is set, which can happen when
> +# the compiler is run outside of a stdenv or intentionally in an environment with no environment variables set.
> +DEVELOPER_DIR=${DEVELOPER_DIR_@suffixSalt@:-@fallback_sdk@}

It looks like `@fallback_sdk` isn’t substituted as of the commit that adds this.
