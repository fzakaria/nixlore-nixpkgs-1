From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mycelium: init
Date: Mon, 18 Mar 2024 17:09:19 +0000
Message-ID: <296949.rc1528951264@nixpkgs.nixlore.dev>
In-Reply-To: <296949.rc1528913275@nixpkgs.nixlore.dev>
References: <296949@nixpkgs.nixlore.dev> <296949.rc1528913275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296949#discussion_r1528951264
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

Just by looking at the "peers" config option, this strongly suggests there's no other peers.

The boostrap peers are not in that list, they're not discoverable via `config.` either.

What about my initial proposal, calling this `extraPeers`, and documenting it with "List of peers to connect to, in addition to these potentially enabled by `addHostedPublicNodes`"?

That should make it clear that these are not the only peers.
