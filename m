From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flood: init
Date: Wed, 07 Feb 2024 07:27:58 +0000
Message-ID: <269726.rc1481000906@nixpkgs.nixlore.dev>
In-Reply-To: <269726.patch.aff5b3aa1a95@nixpkgs.nixlore.dev>
References: <269726@nixpkgs.nixlore.dev> <269726.patch.aff5b3aa1a95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269726#discussion_r1481000906
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/flood.nix b/nixos/modules/services/torrent/flood.nix
> @@ -0,0 +1,287 @@
> [...]
> +let
> +  cfg = config.services.flood;
> +in
> +{
> +  options = {
> +    services = {
> +      flood = {
> +        enable = lib.mkEnableOption (lib.mdDoc "Flood daemon");

`lib.mdDoc` is now just an alias and can be safely removed everywhere.
see https://github.com/NixOS/nixpkgs/commit/d36f950d405369abca5144b14a201bc25c4a080a and https://github.com/NixOS/nixpkgs/pull/237557
