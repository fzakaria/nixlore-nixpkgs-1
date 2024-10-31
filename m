From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opnborg: init module
Date: Thu, 31 Oct 2024 16:24:34 +0000
Message-ID: <351630.rc1824778787@nixpkgs.nixlore.dev>
In-Reply-To: <351630.patch.7b44b6b940d0@nixpkgs.nixlore.dev>
References: <351630@nixpkgs.nixlore.dev> <351630.patch.7b44b6b940d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351630#discussion_r1824778787
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/opnborg.nix b/nixos/modules/services/monitoring/opnborg.nix
> @@ -0,0 +1,104 @@
> [...]
> +let
> +  cfg = config.services.opnborg;
> +in
> +{
> +  options.services.opnborg = {
> +    enable = mkEnableOption "opnborg";
> +
> +    user = mkOption {

Do you need a fixed user for this service? Or can a systemd DynamicUser be used?

I think the main reason for needing a "real" user is if a local user needs to interact with the data directly, outside of the service. If the data is only accessed via the service than DynamicUser is the easiest solution.
