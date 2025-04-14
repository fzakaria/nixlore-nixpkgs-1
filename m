From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild: Fix quoting in build-image output, improve docs
Date: Mon, 14 Apr 2025 10:50:22 +0000
Message-ID: <398529.rc2041897549@nixpkgs.nixlore.dev>
In-Reply-To: <398529.rc2041855727@nixpkgs.nixlore.dev>
References: <398529@nixpkgs.nixlore.dev> <398529.rc2041855727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398529#discussion_r2041897549
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/building-images-via-nixos-rebuild-build-image.chapter.md b/nixos/doc/manual/installation/building-images-via-nixos-rebuild-build-image.chapter.md
> @@ -2,15 +2,26 @@
>  
>  Nixpkgs contains a variety of modules to build custom images for different virtualization platforms and cloud providers, such as e.g. `amazon-image.nix` and `proxmox-lxc.nix`.
>  
> -While those can be imported individually, `system.build.images` provides an attribute set mapping variant names to image derivations. Available variants are defined - end extendable - in `image.modules`, an attribute set mapping variant names to a list of NixOS modules.
> +While those can be imported directly, `system.build.images` provides an attribute set mapping variant names to image derivations. Available variants are defined - end extendable - in `image.modules`, an attribute set mapping variant names to NixOS modules.
>  
> -All of those images can be built via both, their `system.build.image` attribute, and the CLI `nixos-rebuild build-image`. To build i.e. an Amazon image from your existing NixOS configuration:
> +All of those images can be built via both, their `system.build.image` attribute, as well as the CLI command `nixos-rebuild build-image`. To build i.e. an Amazon image from your existing NixOS configuration, run:

I applied it to the block on customizing images below, but I don't think rendering this part as a <detail> which is collapsed by default in the manual is a good idea. It's pretty much at the core of this section, not an extra example or such.

Is there a way to not collapse it?

While looking for examples in `nixos/doc/manual` and grepping for example blocks, I only found a single one in "customising packages".
