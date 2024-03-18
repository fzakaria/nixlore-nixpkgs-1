From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mycelium: init
Date: Mon, 18 Mar 2024 16:48:23 +0000
Message-ID: <296949.rc1528913275@nixpkgs.nixlore.dev>
In-Reply-To: <296949.patch.b82a5ef76415@nixpkgs.nixlore.dev>
References: <296949@nixpkgs.nixlore.dev> <296949.patch.b82a5ef76415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296949#discussion_r1528913275
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mycelium.nix b/nixos/modules/services/networking/mycelium.nix
> @@ -0,0 +1,119 @@
> [...]
> +  cfg = config.services.mycelium;
> +in
> +{
> +  options.services.mycelium = {
> +    enable = lib.mkEnableOption "mycelium network";
> +    peers = lib.mkOption {
> +      type = lib.types.listOf lib.types.str;
> +      description = "List of peers to connect to";

This needs a longer description / defaultText, to make it obvious the hosted peers are also added, at least it it's not explicitly disabled.
