From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chasemapper: init at 1.5.3
Date: Sun, 27 Apr 2025 19:35:11 +0000
Message-ID: <400088.rc2062706124@nixpkgs.nixlore.dev>
In-Reply-To: <400088.rc2062701911@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev> <400088.rc2062701911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088#discussion_r2062706124
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/chasemapper.nix b/nixos/modules/services/web-apps/chasemapper.nix
> @@ -0,0 +1,495 @@
> [...]
> +        profile_selection = {
> +          profile_count = lib.mkOption {
> +            default = 2;
> +            description = ''
> +              How many profiles have been defined
> +            '';
> +            type = lib.types.int;
> +          };

This is basically a 1:1 mapping of the chasemapper config file. Did we want to have our own format and have some kind of logic to map it to the config that chasemapper expects? I was thinking this would make the docs harder to follow, plus it would be more work to update in the future
