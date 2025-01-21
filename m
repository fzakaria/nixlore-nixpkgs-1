From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson.setupHook: build test targets
Date: Tue, 21 Jan 2025 14:54:08 +0000
Message-ID: <374564.rc1923874606@nixpkgs.nixlore.dev>
In-Reply-To: <374564.patch.daffb642b204@nixpkgs.nixlore.dev>
References: <374564@nixpkgs.nixlore.dev> <374564.patch.daffb642b204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374564#discussion_r1923874606
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/setup-hook.sh b/pkgs/by-name/me/meson/setup-hook.sh
> @@ -58,6 +58,14 @@ mesonCheckPhase() {
> [...]
>  
> +    # Parallel building is enabled by default.
> +    local buildCores=1
> +    if [ "${enableParallelBuilding-1}" ]; then
> +        buildCores="$NIX_BUILD_CORES"
> +    fi
> +
> +    TERM=dumb ninja -j"$buildCores" $ninjaFlags "${ninjaFlagsArray[@]}" meson-test-prereq

This introduces an explicit dependency on `ninja`. I wonder if we should use `meson compile` instead.

But perhaps it is not important as we do not support any other backend anyway.
