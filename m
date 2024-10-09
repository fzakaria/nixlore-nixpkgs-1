From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_testing: enable Rust by default if available
Date: Wed, 09 Oct 2024 22:34:11 +0000
Message-ID: <345980.rc1794316829@nixpkgs.nixlore.dev>
In-Reply-To: <345980.patch.067f0b55eeb4@nixpkgs.nixlore.dev>
References: <345980@nixpkgs.nixlore.dev> <345980.patch.067f0b55eeb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345980#discussion_r1794316829
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -108,6 +108,7 @@ let
>  
>    commonStructuredConfig = import ./common-config.nix {
>      inherit lib stdenv version;
> +    rustAvailable = lib.meta.availableOn stdenv.hostPlatform rustc;

I don't think this is quite right — even if rustc is not available for the platform we're building for, rustc on the build platform might still be able to build Linux for it. I added a mechanism recently for doing this check properly — see gstreamer (in staging-next) for an example.
