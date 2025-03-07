From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Fri, 07 Mar 2025 14:27:52 +0000
Message-ID: <372170.rc1985149946@nixpkgs.nixlore.dev>
In-Reply-To: <372170.patch.109a6a9d1e13@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.patch.109a6a9d1e13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r1985149946
X-GitHub-Login: hsjobeki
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

What do you think about `services.<serviceName>.instances.<instanceName>` ?

Pro:
Would allow later introduction of `service` level attributes within the `services.<serviceName>` attribute and therefore making it more forward compatible.

Cons:
Choosing an `instanceName` could be less intuitiv since it is arbitrary
