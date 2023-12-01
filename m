From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] In-kernel Rust on Linux (Optional)
Date: Fri, 01 Dec 2023 01:42:14 +0000
Message-ID: <271222.rc1411504695@nixpkgs.nixlore.dev>
In-Reply-To: <271222.patch.46bb06731e27@nixpkgs.nixlore.dev>
References: <271222@nixpkgs.nixlore.dev> <271222.patch.46bb06731e27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271222#discussion_r1411504695
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -117,6 +118,8 @@ let
>          map ({extraConfig ? "", ...}: extraConfig) kernelPatches;
>      in lib.concatStringsSep "\n" ([baseConfigStr] ++ configFromPatches);
>  
> +  withRust = ((configfile.moduleStructuredConfig.settings.RUST or {}).tristate or null) == "y";

If Rust support is ever opt-out (i.e. on-by-default), then *that* is where you would put the `isX86` check -- i.e. `, withRust ? stdenv.hostPlatform.isx86`.
