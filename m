From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix appliance-repart-image NixOS VM test
Date: Sat, 27 Jan 2024 22:39:28 +0000
Message-ID: <284174.rc1468672911@nixpkgs.nixlore.dev>
In-Reply-To: <284174.patch.4e139026b506@nixpkgs.nixlore.dev>
References: <284174@nixpkgs.nixlore.dev> <284174.patch.4e139026b506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284174#discussion_r1468672911
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
> @@ -135,6 +135,16 @@ in
>        '';
>      };
>  
> +    sectorSize = lib.mkOption {
> +      type = with lib.types; nullOr (enum [ 512 1024 2048 4096 ]);
> +      default = null;

```suggestion
      default = 512;
```
