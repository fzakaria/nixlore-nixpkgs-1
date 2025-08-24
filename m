From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fzf-tab-completion: init at 0-unstable-2026-01-31
Date: Sun, 24 Aug 2025 12:42:42 +0000
Message-ID: <403580.rc2296646458@nixpkgs.nixlore.dev>
In-Reply-To: <403580.rc2296513411@nixpkgs.nixlore.dev>
References: <403580@nixpkgs.nixlore.dev> <403580.rc2296513411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403580#discussion_r2296646458
X-GitHub-Login: phanirithvij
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

looking at the logs https://logs.ofborg.org/?key=nixos/nixpkgs.403580&attempt_id=a1f497ad-0949-4081-8c46-49463f116ae1 I think fzf-tab-completion derivation also needs the badPlatforms set because rl_custom_complete is a dependency.

I belive all the ofborg checks are occuring (nothing to do with badplatforms), just that the darwin ones are slow as usual.
