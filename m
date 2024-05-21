From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ayatana-indicator-display: init & add to Lomiri
Date: Tue, 21 May 2024 14:29:40 +0000
Message-ID: <305516.rc1608438092@nixpkgs.nixlore.dev>
In-Reply-To: <305516.rc1608396986@nixpkgs.nixlore.dev>
References: <305516@nixpkgs.nixlore.dev> <305516.rc1608396986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305516#discussion_r1608438092
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ayatana-indicators.nix b/nixos/tests/ayatana-indicators.nix
> @@ -39,6 +40,7 @@ in {
>      # Setup needed by some indicators
>  
>      services.accounts-daemon.enable = true; # messages
> +    # services.geoclue2.enable = true; # display, maybe not a good idea to enable this for reproducibility?

I haven't tested this, I just didn't think that tests should have any geolocation interactions happening inside of them. AI-display can use `xsct` to change the screen temperature based on geoclue information, not sure if that could i.e. mess up any of the OCR.
