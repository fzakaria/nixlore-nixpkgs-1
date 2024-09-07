From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] package overrides using a mini module system
Date: Sat, 07 Sep 2024 23:48:39 +0000
Message-ID: <312432.rc1749005307@nixpkgs.nixlore.dev>
In-Reply-To: <312432.rc1747987023@nixpkgs.nixlore.dev>
References: <312432@nixpkgs.nixlore.dev> <312432.rc1747987023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312432#discussion_r1749005307
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/options.nix b/pkgs/development/libraries/ffmpeg/options.nix
> @@ -0,0 +1,752 @@
> [...]
> +  # Checks whether the given variant of the flag is contained in the currently
> +  # active variant. full ⊃ small ⊃ headless
> +  isInVariant = flagVariant:
> +    let
> +      checks = {
> +        full = variant == variants.full;
> +        small = variant == variants.small || checks.full;
> +        headless = variant == variants.headless || checks.small;

The function works the other way around: checking whether the feature should be enabled in a certain variant. Any feature that is enabled in headless should also be enabled in full but not vice versa.

This is analogous to how `with*Deps` worked before.
