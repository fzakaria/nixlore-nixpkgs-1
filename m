From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/repart-image: refactor to use mkDerivation instead of runCommand
Date: Tue, 19 Mar 2024 18:11:52 +0000
Message-ID: <297224.rc1530864819@nixpkgs.nixlore.dev>
In-Reply-To: <297224.rc1530821301@nixpkgs.nixlore.dev>
References: <297224@nixpkgs.nixlore.dev> <297224.rc1530821301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297224#discussion_r1530864819
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
> @@ -211,6 +211,15 @@ in
>        '';
>      };
>  
> +    finalPartitions = lib.mkOption {

I don't think there is any. This way seems more intuitive to me, specifying an option as a single source of truth and referencing that where needed. The difference from a user perspective would be `config.image.repart.finalPartitions` vs. `config.image.repart.image.passthru.finalPartitions`. I don't see any strong argument for either approach %)
