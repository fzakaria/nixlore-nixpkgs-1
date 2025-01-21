From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson.setupHook: build test targets
Date: Tue, 21 Jan 2025 15:04:47 +0000
Message-ID: <374564.rc1923892138@nixpkgs.nixlore.dev>
In-Reply-To: <374564.rc1923874606@nixpkgs.nixlore.dev>
References: <374564@nixpkgs.nixlore.dev> <374564.rc1923874606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374564#discussion_r1923892138
X-GitHub-Login: eli-schwartz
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

For several reasons this doesn't matter:
- meson only supports two other backends, that being Microsoft Visual Studio and Apple Xcode, in both cases the intent is purely to support users of IDEs so there is no actual benefit to enabling those backends. Both backends are ***really slow*** so you literally shoot yourself in the foot by using it, unless you specifically need your IDE to parse the definition files and this is more important to you than any other possible factor including speed.
- meson will ALWAYS use ninja, unless you manually pass a setup flag to use a different backend, which means it is impossible to use a different backend by accident. You have to explicitly change NixOS to make NixOS activate e.g. Xcode as an OS-specific change, before this becomes relevant
- the `meson-test-prereq` target is only created on ninja
- When using another backend and running `meson test` in earlier versions of meson, it will print the message "Only ninja backend is supported to rebuild tests before running them." and then run tests without rebuilding them
