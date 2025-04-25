From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Fri, 25 Apr 2025 09:45:08 +0000
Message-ID: <372170.rc2059917987@nixpkgs.nixlore.dev>
In-Reply-To: <372170.rc1985149946@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.rc1985149946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r2059917987
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/system.nix b/nixos/modules/system/service/systemd/system.nix
> @@ -0,0 +1,89 @@
> [...]
> +  # First half of the magic: mix systemd logic into the otherwise abstract services
> +  options = {
> +    system.services = mkOption {
> +      description = ''
> +        A collection of NixOS [modular services](https://nixos.org/manual/nixos/unstable/#modular-services) that are configured as systemd services.
> +      '';
> +      type = types.attrsOf (
> +        types.submoduleWith {

This mechanism is mostly intended for services that can be specified in a modular manner.
Any non-modular aspects are still the responsibility of the user or caller.

For instance, the NixOS module for the OpenSSH service could be factored into two parts: a modular service module that knows things about invoking `sshd`, and a NixOS module that creates an instance of that module and opens a port for it.

Allocating ports requires a degree of "global" knowledge that makes it [tricky](https://github.com/NixOS/rfcs/pull/151) to handle it automatically.
As for users, we could provide a semi-portable option that enables the creation of a user, whose name is derived from the instance name/path (ie path when it's a sub-service of another service).
If a different naming scheme for users is required, then that would have to be facilitated by the caller.
