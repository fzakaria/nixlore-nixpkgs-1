From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Fri, 25 Apr 2025 10:42:27 +0000
Message-ID: <372170.rc2060001674@nixpkgs.nixlore.dev>
In-Reply-To: <372170.patch.109a6a9d1e13@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.patch.109a6a9d1e13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r2060001674
X-GitHub-Login: ghost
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

It's awkward that `system.services` is defined in a systemd specific module and the portable services are defined by importing `systemd/service.nix` -> `portable/service.nix`. Modules for other service-managers need to be imported here, as far as I can tell. But I think it's fine for now.
