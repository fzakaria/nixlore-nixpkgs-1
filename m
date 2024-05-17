From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia-container-toolkit: add option for driver path
Date: Fri, 17 May 2024 17:55:46 +0000
Message-ID: <312253.rc1605377854@nixpkgs.nixlore.dev>
In-Reply-To: <312253.patch.21beeeb9b6e7@nixpkgs.nixlore.dev>
References: <312253@nixpkgs.nixlore.dev> <312253.patch.21beeeb9b6e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312253#discussion_r1605377854
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix
> @@ -17,11 +17,14 @@
>      (mount:
>        ["${lib.getExe jq} '${jqAddMountExpression} ${builtins.toJSON (mkMount mount)}'"])
>      mounts;
> +  ldLibraryPathExport = if builtins.isString nvidia-driver then "export LD_LIBRARY_PATH=${nvidia-driver}/lib" else "";

Why this behavior only when the provided path is a string? Please explain a little further how this new attribute might be used.

I would like to avoid surprises when `nvidia-driver` is something other than `null` and a string, we will silently fallback to not use the provided parameter. Is there any chance for the user to have provided a nix path?

Also, can we use a flag of `nvidia-ctk cdi generate` rather than using an envvar? I see `--driver-root`; others might be relevant too. I think this is more explicit and lets less room for unexpected behaviors.
