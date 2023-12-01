From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] In-kernel Rust on Linux (Optional)
Date: Fri, 01 Dec 2023 12:06:14 +0000
Message-ID: <271222.rc1412025584@nixpkgs.nixlore.dev>
In-Reply-To: <271222.rc1411505026@nixpkgs.nixlore.dev>
References: <271222@nixpkgs.nixlore.dev> <271222.rc1411505026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271222#discussion_r1412025584
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -202,7 +209,7 @@ let
>      inherit kernelPatches randstructSeed extraMakeFlags extraMeta configfile;
>      pos = builtins.unsafeGetAttrPos "version" args;
>  
> -    config = { CONFIG_MODULES = "y"; CONFIG_FW_LOADER = "m"; };
> +    config = { CONFIG_MODULES = "y"; CONFIG_FW_LOADER = "m"; } // lib.optionalAttrs withRust { CONFIG_RUST = "y"; };

This is unfortunate indeed, but we pass it along for the same reason we pass `CONFIG_MODULES` along. In `manual-config.nix` we would need to look into the config file to figure this out, which we can't, because this would imply IFD.

I don't think there is a beautiful solution here.

Maybe @K900 has an opinion here as well.
