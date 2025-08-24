From: "bmrips" <bmrips@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fzf-tab-completion: init at 0-unstable-2026-01-31
Date: Sun, 24 Aug 2025 12:16:09 +0000
Message-ID: <403580.rc2296637841@nixpkgs.nixlore.dev>
In-Reply-To: <403580.rc2296513411@nixpkgs.nixlore.dev>
References: <403580@nixpkgs.nixlore.dev> <403580.rc2296513411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403580#discussion_r2296637841
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rl/rl_custom_function/package.nix b/pkgs/by-name/rl/rl_custom_function/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  meta = {
> +    description = "Inject custom functions into readline";
> +    homepage = "https://github.com/lincheney/rl_custom_function";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = [ lib.maintainers.bmrips ];
> +    platforms = lib.platforms.all;
> +    badPlatforms = [ "lib.systems.inspect.platformPatterns.isAarch" ];

Actually, despite setting `meta.badPlatforms` to `[ lib.systems.inspect.patterns.isAarch ]` or `lib.platforms.aarch`, the check for aarch64-linux is run and the check for x86_64-darwin is not run. Do you have any idea what I missed?
