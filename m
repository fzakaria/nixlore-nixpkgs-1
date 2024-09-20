From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add support for building fully dm-verity protected images with systemd-repart
Date: Fri, 20 Sep 2024 12:29:16 +0000
Message-ID: <343252.rc1768528234@nixpkgs.nixlore.dev>
In-Reply-To: <343252.rc1768487259@nixpkgs.nixlore.dev>
References: <343252@nixpkgs.nixlore.dev> <343252.rc1768487259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343252#discussion_r1768528234
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-verity-store.nix b/nixos/modules/image/repart-verity-store.nix
> @@ -0,0 +1,198 @@
> [...]
> +    pkgs.buildPackages.writers.writePython3Bin "assert_uki_repart_match.py"
> +      {
> +        flakeIgnore = [ "E501" ]; # ignores PEP8's line length limit of 79 (black defaults to 88 characters)
> +      }
> +      (
> +        builtins.replaceStrings [ "@NIX_STORE_VERITY@" ] [
> +          partitionTypes.usr-verity
> +        ] (builtins.readFile ./assert_uki_repart_match.py)

Personally, I'd prefer to keep the approach using builtins, given that this replacement is simple enough and the source file is in-tree
