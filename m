From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson.setupHook: build test targets
Date: Sun, 19 Jan 2025 00:54:27 +0000
Message-ID: <374564.rc1921304550@nixpkgs.nixlore.dev>
In-Reply-To: <374564.patch.daffb642b204@nixpkgs.nixlore.dev>
References: <374564@nixpkgs.nixlore.dev> <374564.patch.daffb642b204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374564#discussion_r1921304550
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

Do this work?

If yes, can you make the check more explicit for readability?
