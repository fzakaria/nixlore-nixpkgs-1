From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Sun, 19 Nov 2023 15:14:39 +0000
Message-ID: <268378.rc1398418887@nixpkgs.nixlore.dev>
In-Reply-To: <268378.patch.df48d10e6694@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.patch.df48d10e6694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1398418887
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/comfyui.nix b/nixos/modules/services/web-apps/comfyui.nix
> @@ -0,0 +1,136 @@
> [...]
> +
> +      port = mkOption {
> +        type = types.int;
> +        default = 8188;
> +        description = mdDoc "Set the listen port for the Web UI and API.";
> +      };
> +
> +      extraArgs = mkOption {

This could be `types.attrsOf types.str` and merged with the attrset on line 124.
In this way the option would allow for better composability.
