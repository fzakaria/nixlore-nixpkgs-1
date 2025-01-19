From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson.setupHook: build test targets
Date: Sun, 19 Jan 2025 14:20:11 +0000
Message-ID: <374564.rc1921565570@nixpkgs.nixlore.dev>
In-Reply-To: <374564.rc1921304550@nixpkgs.nixlore.dev>
References: <374564@nixpkgs.nixlore.dev> <374564.rc1921304550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374564#discussion_r1921565570
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/setup-hook.sh b/pkgs/by-name/me/meson/setup-hook.sh
> @@ -58,6 +58,14 @@ mesonCheckPhase() {
>          flagsArray+=("--timeout-multiplier=0")
>      fi
>  
> +    # Parallel building is enabled by default.
> +    local buildCores=1
> +    if [ "${enableParallelBuilding-1}" ]; then

#TIL  

ripgrepping through nixpkgs I found a few examples. This is not the only way out there but it's already used so fine by me (ACK?).

there is also:
- `if [[ -n "${enableParallelBuilding-}" ]]; then`
- `if [[ -z ${enableParallelBuilding-} ]]; then`
- `''${enableParallelBuilding:+-j$NIX_BUILD_CORES}"` which expands into a flag
- `if [[ ! -v enableParallelBuilding || -n "${enableParallelBuilding-}" ]]; then`: which I found in haredo
