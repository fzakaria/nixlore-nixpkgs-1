From: "n-hass" <n-hass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duti: update to new darwin SDK pattern
Date: Sat, 23 Nov 2024 02:29:49 +0000
Message-ID: <357745.rc1855014448@nixpkgs.nixlore.dev>
In-Reply-To: <357745.rc1854298244@nixpkgs.nixlore.dev>
References: <357745@nixpkgs.nixlore.dev> <357745.rc1854298244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357745#discussion_r1855014448
X-GitHub-Login: n-hass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/duti/default.nix b/pkgs/os-specific/darwin/duti/default.nix
> @@ -10,15 +16,14 @@ stdenv.mkDerivation rec {
> [...]
> -    # NOTE: this is different than stdenv.hostPlatform.config!
> -    "--host=x86_64-apple-darwin18"
> -  ];
> +  # needed to prevent duti from trying to guess our sdk
> +  # NOTE: this is different than stdenv.hostPlatform.config!
> +  configureFlags =
> +    lib.optionals stdenv.hostPlatform.isAarch64 [ "--host=aarch64-apple-darwin18" ]
> +    ++ lib.optionals stdenv.hostPlatform.isx86_64 [ "--host=x86_64-apple-darwin18" ];

Sure, changed. But I can’t see how to remove the host flag - you still end up with failure on newer systems as host will be set to an unhandled version (eg `darwin24` on latest macOS). Any suggestions, or are you happy with the latest commit?
