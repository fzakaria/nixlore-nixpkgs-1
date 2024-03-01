From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: add `extraConfig` / `extraScripts` options for WirePlumber 0.5
Date: Fri, 01 Mar 2024 06:34:08 +0000
Message-ID: <292115.rc1508537604@nixpkgs.nixlore.dev>
In-Reply-To: <292115.rc1508295604@nixpkgs.nixlore.dev>
References: <292115@nixpkgs.nixlore.dev> <292115.rc1508295604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292115#discussion_r1508537604
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
> @@ -4,6 +4,42 @@ let
> [...]
>    pwUsedForAudio = pwCfg.audio.enable;
> +  configUnwantedUnsettingWarning = ''
> +    When setting attributes here, make sure to copy the default attributes
> +    along up to the top-level attribute that you're modifying. Otherwise
> +    you'll unset all other attributes. This means that if you want to change
> +    "lorem" in the following:
> +    ```
> +      foo = {

I've changed that to a real world example. It contains a few less cases for what might go wrong, but it should be more relatable and I hope more understandable in general.
