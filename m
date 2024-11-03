From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] lib: add option parameter for default value priority
Date: Sun, 03 Nov 2024 11:27:56 +0000
Message-ID: <296979.rc1826960433@nixpkgs.nixlore.dev>
In-Reply-To: <296979.patch.75ca5935f1fa@nixpkgs.nixlore.dev>
References: <296979@nixpkgs.nixlore.dev> <296979.patch.75ca5935f1fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296979#discussion_r1826960433
X-GitHub-Login: roberth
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

I don't think we're in a hurry, but let's plan the migration to start in July when the alternative is widely available.

```suggestion
  defaultOverridePriority = warnIf (oldestSupportedReleaseIsAtLeast 2505) "lib.modules.defaultOverridePriority is deprecated. Please use lib.modules.priorities.baseline instead." priorities.baseline;
```
