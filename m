From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/espanso: fix wayland problems due to missing capabilities
Date: Mon, 16 Dec 2024 20:02:17 +0000
Message-ID: <328890.rc1887518306@nixpkgs.nixlore.dev>
In-Reply-To: <328890.rc1885914843@nixpkgs.nixlore.dev>
References: <328890@nixpkgs.nixlore.dev> <328890.rc1885914843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328890#discussion_r1887518306
X-GitHub-Login: pitkling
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

Indeed, that's an alternative I thought about in the beginning. My main motivation for going this route was that it seems lower maintenance wrt upstream changes. With the wrapper library, no matter which of the Espanso subcommands perform a fork (now or sometime in the future), it is always caught and redirected. Patching the code would require manual updates.

I should also mention that, ideally, such an automatic fork redirect or something similar would be handled internally by `security.wrappers`. The reason that's currently not working has to do with the way how Espanso yields the capabilities early and relies on file capabilities to regain them when required (see [this comment](https://github.com/NixOS/nixpkgs/pull/328890#issuecomment-2265028930)).
