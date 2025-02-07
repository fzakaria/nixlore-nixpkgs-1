From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nocodb: init
Date: Fri, 07 Feb 2025 01:04:19 +0000
Message-ID: <378544.rc1945745480@nixpkgs.nixlore.dev>
In-Reply-To: <378544.patch.0614426abdcf@nixpkgs.nixlore.dev>
References: <378544@nixpkgs.nixlore.dev> <378544.patch.0614426abdcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378544#discussion_r1945745480
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nocodb.nix b/nixos/modules/services/misc/nocodb.nix
> @@ -0,0 +1,60 @@
> [...]
> +in
> +{
> +  meta.maintainers = with lib.maintainers; [ sinanmohd ];
> +
> +  options.services.nocodb = {
> +    enable = lib.mkEnableOption "nocodb";
> +    package = lib.mkPackageOption pkgs "nocodb" { };
> +

A little detail that I think it would be a nice touch:

You can set which port the service will listen on by passing it to the PORT variable, the standard here is to define a port option with `types.port` type.
