From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add support for building fully dm-verity protected images with systemd-repart
Date: Fri, 20 Sep 2024 15:16:21 +0000
Message-ID: <343252.rc1768803250@nixpkgs.nixlore.dev>
In-Reply-To: <343252.rc1768798223@nixpkgs.nixlore.dev>
References: <343252@nixpkgs.nixlore.dev> <343252.rc1768798223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343252#discussion_r1768803250
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-verity-store.nix b/nixos/modules/image/repart-verity-store.nix
> @@ -0,0 +1,209 @@
> [...]
> +
> +    image.repart.partitions = {
> +      # dm-verity hash partition
> +      ${cfg.partitionIds.store-verity}.repartConfig = {
> +        Type = partitionTypes.usr-verity;
> +        Verity = "hash";
> +        VerityMatchKey = lib.mkDefault verityMatchKey;
> +        Label = lib.mkDefault "store-verity";

I intentionally left this out from the module and only use it in the test.
In a real-world scenario with sysupdate and A/B boot you want this partition to have a fixed size that accommodates hashes for a nix store partition of later generations, that are potentially larger than the initial one.
