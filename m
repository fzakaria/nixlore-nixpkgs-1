From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] lib: add option parameter for default value priority
Date: Sun, 03 Nov 2024 21:35:45 +0000
Message-ID: <296979.rc1827071575@nixpkgs.nixlore.dev>
In-Reply-To: <296979.patch.75ca5935f1fa@nixpkgs.nixlore.dev>
References: <296979@nixpkgs.nixlore.dev> <296979.patch.75ca5935f1fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296979#discussion_r1827071575
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1023,12 +1025,32 @@ let
> [...]
> -  defaultOverridePriority = 100;
> -  mkImageMediaOverride = mkOverride 60; # image media profiles can be derived by inclusion into host config, hence needing to override host config, but do allow user to mkForce
> -  mkForce = mkOverride 50;
> -  mkVMOverride = mkOverride 10; # used by ‘nixos-rebuild build-vm’
> +  priorities = {
> +    # Priority of options' default values
> +    optionDefault = 1500;
> +    # Used in config sections of non-user modules to set a default.

I retained this docstring but it's terrible, it should be explained better.
