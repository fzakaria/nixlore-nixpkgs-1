From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Wed, 05 Mar 2025 23:16:00 +0000
Message-ID: <372170.rc1982319790@nixpkgs.nixlore.dev>
In-Reply-To: <372170.patch.1f4e47626931@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.patch.1f4e47626931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r1982319790
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/modular-services.md b/nixos/doc/manual/development/modular-services.md
> @@ -0,0 +1,91 @@
> +
> +# Modular Services {#modular-services}
> +
> +Status: in development. This functionality is new in NixOS 25.05, and significant changes should be expected. We'd love to hear your feedback in
> +
> +Traditionally, NixOS services were defined using sets of options *in* modules, not *as* modules. This made them non-modular, resulting in problems with composability, reuse, and portability.
> +
> +A *modular service* is a [module] that defines values for a core set of options, including which program to run.

I'm trying to understand what this text is trying to tell me, and it seems we're missing some prerequisites. Please correct this if I'm getting it wrong.

I'm saying *configuration management framework* instead of *configuration manager* to emphasize the fact that values are plugged into a scaffold. The part where e.g. NixOS "actively manages" is very small in comparison to the scaffold aspect.

```suggestion
A configuration management framework is an application of `evalModules` with the `class` and `specialArgs` input attribute set to particular values.
NixOS is such a configuration management framework, and so are [Home Manager](https://github.com/nix-community/home-manager) and [`nix-darwin`](https://github.com/lnl7/nix-darwin).

The service management component of a configuration management framework is the set of module options that connects Nix expressions with the underlying service (or process) manager.
For NixOS this is the module wrapping [`systemd`](https://systemd.io/), on `nix-darwin` this is the module wrapping [`launchd`](https://en.wikipedia.org/wiki/Launchd).

A *modular service* is a [module] that defines values for a core set of options declared in the service management component of a configuration management framework, including which program to run.
Since it's a module, it can be composed with other modules via `imports` to extend its functionality.
```
