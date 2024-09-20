From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add support for building fully dm-verity protected images with systemd-repart
Date: Fri, 20 Sep 2024 15:38:22 +0000
Message-ID: <343252.rc1768830343@nixpkgs.nixlore.dev>
In-Reply-To: <343252.patch.942588c6866d@nixpkgs.nixlore.dev>
References: <343252@nixpkgs.nixlore.dev> <343252.patch.942588c6866d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343252#discussion_r1768830343
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-verity-store.nix b/nixos/modules/image/repart-verity-store.nix
> @@ -0,0 +1,209 @@
> [...]
> +        builtins.replaceStrings [ "@NIX_STORE_VERITY@" ] [
> +          partitionTypes.usr-verity
> +        ] (builtins.readFile ./assert_uki_repart_match.py)
> +      );
> +in
> +{
> +  options.image.repart.verityStore = {
> +    enable = lib.mkEnableOption "enable building images with a dm-verity protected store";

I keep forgetting whether or not the text prefix from mkEnableOption includes "enable" or not.

It does -> I'll rephrase
