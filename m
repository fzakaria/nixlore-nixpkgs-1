From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Fri, 07 Mar 2025 17:33:12 +0000
Message-ID: <372170.rc1985443422@nixpkgs.nixlore.dev>
In-Reply-To: <372170.rc1985149946@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.rc1985149946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r1985443422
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

@hsjobeki what you call a service in your suggestion is currently a service _module_ (i.e. a Module System module, a file, a `deferredModule` value, etc).
What you call an instance is a _submodule_ evaluation, which is a Module System _configuration_ (ie `evalModules` result) turned into an option value.

By using "first class" module values for the services, we avoid having to duplicate this concept as options, and eventually create a bespoke namespacing system to facilitate working with those. Instead, we can use the existing naming and scoping facilities (Nix lexical scope, path literals, Module System module arguments) to handle the logistics around service modules.

This keeps the option tree simple and clean.
