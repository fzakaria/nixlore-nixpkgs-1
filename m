From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] lib: add option parameter for default value priority
Date: Sun, 03 Nov 2024 21:34:18 +0000
Message-ID: <296979.rc1827071327@nixpkgs.nixlore.dev>
In-Reply-To: <296979.rc1826960433@nixpkgs.nixlore.dev>
References: <296979@nixpkgs.nixlore.dev> <296979.rc1826960433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296979#discussion_r1827071327
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1023,12 +1025,32 @@ let
> [...]
> +  mkConfigDefault = mkOverride priorities.configDefault;
> +  mkImageMediaOverride = mkOverride priorities.mediaOverride;
> +  mkForce = mkOverride priorities.force;
> +  mkVMOverride = mkOverride priorities.vmOverride;
> +
> +  # Legacy aliases
> +  mkDefault = mkConfigDefault;
> +  defaultOverridePriority = priorities.baseline; # Deprecated! Please use priorities.baseline instead.

Good idea, I'll mark both as deprecated as of next year and will check for usages inside of Nixpkgs.
