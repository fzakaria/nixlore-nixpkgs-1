From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/espanso: fix wayland problems due to missing capabilities
Date: Sun, 15 Dec 2024 22:44:05 +0000
Message-ID: <328890.rc1885914843@nixpkgs.nixlore.dev>
In-Reply-To: <328890.patch.4e3840d5a100@nixpkgs.nixlore.dev>
References: <328890@nixpkgs.nixlore.dev> <328890.patch.4e3840d5a100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328890#discussion_r1885914843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/espanso-capdacoverride/espanso-capdacoverride.nix b/nixos/modules/programs/espanso-capdacoverride/espanso-capdacoverride.nix
> @@ -0,0 +1,60 @@
> [...]
> +  wrapperLibName = "wrapper-lib.so";
> +  wrapperLibSource = "wrapper-lib.c";
> +
> +  # On Wayland, Espanso requires the DAC_OVERRIDE capability. One can create a wrapper binary with this
> +  # capability using the `config.security.wrappers.<name>` framework. However, this is not enough: the
> +  # capability is required by a worker process of Espanso created by forking `/proc/self/exe`, which points
> +  # to the executable **without** the DAC_OVERRIDE capability. Thus, we inject a wrapper library into Espanso
> +  # that redirects requests to `/proc/self/exe` to the binary with the proper capabilities.

We can also just patch the code to point to our correct path which IMO sounds a lot less troublesome than all of this.
