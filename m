From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Fri, 25 Apr 2025 12:39:13 +0000
Message-ID: <372170.rc2060166369@nixpkgs.nixlore.dev>
In-Reply-To: <372170.rc2060001674@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.rc2060001674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r2060166369
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/system.nix b/nixos/modules/system/service/systemd/system.nix
> @@ -0,0 +1,90 @@
> [...]
> +        A collection of NixOS [modular services](https://nixos.org/manual/nixos/unstable/#modular-services) that are configured as systemd services.
> +      '';
> +      type = types.attrsOf (
> +        types.submoduleWith {
> +          class = "service";
> +          modules = [
> +            ./service.nix
> +          ];

A different service manager for `system.services` would imply either
- NixOS offers the choice of a different init system
- or you're using another service manager in addition to systemd

If it's about a different init system, the type of `system.services` could be configured with an option ("dependent type" - trivial in the module system: `type = config.foo;`). Also if it's not about NixOS, e.g. nix-darwin can have its own `system.services` implementation, and I see little opportunity to share code from this file with a nix-darwin provider implementation. (As opposed to the `portable/` files of course)

If it's for an additional service manager, it should have its own option instead, which isn't `system.services`.
