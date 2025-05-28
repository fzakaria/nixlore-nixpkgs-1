From: "Jonas-Sander" <Jonas-Sander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Wed, 28 May 2025 05:30:30 +0000
Message-ID: <372170.rc2110953872@nixpkgs.nixlore.dev>
In-Reply-To: <372170.rc1985149946@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.rc1985149946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r2110953872
X-GitHub-Login: Jonas-Sander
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

From a user perspective I really like `services.<serviceName>.instances.<instanceName>`. I think service level options could be very handy.
