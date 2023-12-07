From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nixpkgs: Properly validate and merge nixpkgs config
Date: Thu, 07 Dec 2023 15:04:37 +0000
Message-ID: <272686.rc1419108991@nixpkgs.nixlore.dev>
In-Reply-To: <272686.patch.338f451606c8@nixpkgs.nixlore.dev>
References: <272686@nixpkgs.nixlore.dev> <272686.patch.338f451606c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272686#discussion_r1419108991
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -151,7 +115,7 @@ in
>          ''
>            { allowBroken = true; allowUnfree = true; }
>          '';
> -      type = configType;
> +      type = types.submodule ../../../pkgs/top-level/config.nix;

I'm debating whether it should be this or `types.deferredModule`, ie pass a whole unevaluated (sub)module to Nixpkgs, and therefore also, make the Nixpkgs entrypoint accept a module for `config`.

The latter is somewhat more in the spirit of turning the "Nixpkgs invocation interface" entirely into a module, which is an admittedly unclear goal of https://github.com/NixOS/nixpkgs/pull/231940.
