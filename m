From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: add __structuredAttrs support to setup hooks
Date: Thu, 28 Mar 2024 23:21:24 +0000
Message-ID: <299622.rc1543835047@nixpkgs.nixlore.dev>
In-Reply-To: <299622.patch.0a73d3d5a7ec@nixpkgs.nixlore.dev>
References: <299622@nixpkgs.nixlore.dev> <299622.patch.0a73d3d5a7ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299622#discussion_r1543835047
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
> @@ -68,62 +79,68 @@ cmakeConfigurePhase() {
> [...]
> +    fi
> +
> +    if [[ -n "${cmakeBackend-}" ]]; then
> +        cmakeFlagsArray=("-G$cmakeBackend" "${cmakeFlagsArray[@]}")
>      fi
> 
> -    echo "cmake flags: $cmakeFlags ${cmakeFlagsArray[@]}"
> +    echo "cmake flags: ${cmakeFlagsArray[*]}"

`echoCmd`?
