From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild: Fix quoting in build-image output, improve docs
Date: Mon, 14 Apr 2025 12:24:50 +0000
Message-ID: <398529.rc2042033734@nixpkgs.nixlore.dev>
In-Reply-To: <398529.rc2041855727@nixpkgs.nixlore.dev>
References: <398529@nixpkgs.nixlore.dev> <398529.rc2041855727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398529#discussion_r2042033734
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

I mean, I do love rabbit-holes as much as any other nix users, but please forgive me if I don't take a detour to the rendering code of the manual while trying to add 3 new paragraphs to it :sweat_smile: 

The exact command I ran inside the manual dir was:

```
rg ':::\{.example'
```

which did catch blocks with anchors.
