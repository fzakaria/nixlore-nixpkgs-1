From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Thu, 25 Jul 2024 05:12:50 +0000
Message-ID: <318226.rc1690825417@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1689525259@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1689525259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1690825417
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
> @@ -1,5 +1,14 @@
> [...]
> +
> +    addToSearchPath CMAKE_LIBRARY_PATH "$1/lib"
> +    addToSearchPath CMAKE_LIBRARY_PATH "$1"
> +
> +    addToSearchPath CMAKE_PREFIX_PATH "$1/lib/cmake"
> +    addToSearchPath CMAKE_PREFIX_PATH "$1/share/cmake"
> +    addToSearchPath CMAKE_PREFIX_PATH "$1/lib"
> +    addToSearchPath CMAKE_PREFIX_PATH "$1/share"

- added a PR to remove strictDeps from kdePackages https://github.com/NixOS/nixpkgs/pull/329822
