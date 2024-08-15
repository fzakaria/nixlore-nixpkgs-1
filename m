From: "iopq" <iopq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v2raya: add cliPackage option
Date: Thu, 15 Aug 2024 13:24:43 +0000
Message-ID: <319526.rc1718401696@nixpkgs.nixlore.dev>
In-Reply-To: <319526.rc1718382858@nixpkgs.nixlore.dev>
References: <319526@nixpkgs.nixlore.dev> <319526.rc1718382858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319526#discussion_r1718401696
X-GitHub-Login: iopq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
> @@ -6,11 +6,22 @@ with lib;
> [...]
> +        relatedPackages = [ "xray" "v2ray" ];
> +      };
>      };
>    };
>  
>    config = mkIf config.services.v2raya.enable {
> -    environment.systemPackages = [ pkgs.v2raya ];
> +    environment.systemPackages = [ (pkgs.v2raya.override { v2ray = config.services.v2raya.cliPackage; }) ];

error: undefined variable 'cfg'

after I added

let
  cfg = config.services.v2raya;
in

at the top the next error is

error: function 'anonymous lambda' called with unexpected argument 'v2ray'

the one that works is `pkgs.v2raya.override`
