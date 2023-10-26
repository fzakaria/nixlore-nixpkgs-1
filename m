From: "9glenda" <9glenda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eza: 0.15.0 -> 0.15.1
Date: Thu, 26 Oct 2023 15:26:44 +0000
Message-ID: <263572.rc1373360419@nixpkgs.nixlore.dev>
In-Reply-To: <263572.patch.d56970119d8c@nixpkgs.nixlore.dev>
References: <263572@nixpkgs.nixlore.dev> <263572.patch.d56970119d8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263572#discussion_r1373360419
X-GitHub-Login: 9glenda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ez/eza/package.nix b/pkgs/by-name/ez/eza/package.nix
> @@ -17,13 +17,13 @@
> [...]
>      owner = "eza-community";
>      repo = "eza";
>      rev = "v${version}";
> -    hash = "sha256-52vBN/EdO0R2Lt/Iv33Odl437I8kgUhxXwtUuiaAcAU=";
> +    hash = "sha256-GovkmMjxHWP9nl0z1LwQrIgT6TkMaYY1wEwAABAYNK0=";
>    };
>  
>    cargoHash = "sha256-j6FsI6FpBXtaNcVDY84UBcqifXuJxBRW5Gdln8pq7Iw=";

I think the cargo hash should be `sha256-7mhGAXfrHfOKdcnCPtYNbNGRVCfVHni80zEAUATPRLk=`
```raw
error: hash mismatch in fixed-output derivation '/nix/store/0v6v2fr8j05w6nmgb6d3jkfdy0f22s0w-eza-0.15.1-vendor.tar.gz.drv':
         specified: sha256-j6FsI6FpBXtaNcVDY84UBcqifXuJxBRW5Gdln8pq7Iw=
            got:    sha256-7mhGAXfrHfOKdcnCPtYNbNGRVCfVHni80zEAUATPRLk=
error: 1 dependencies of derivation '/nix/store/nz1bldx1m9dmfcmdyddld183g655ij58-eza-0.15.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vwq73ksk6rdaw5c7lrpy509gs8rs7nln-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/263572

2 packages failed to build:
eza eza.man

error: build log of '/nix/store/nz1bldx1m9dmfcmdyddld183g655ij58-eza-0.15.1.drv^*' is not available
error: build log of '/nix/store/w8sv5dfwzp7iayfcxwjdpybii66mmslr-eza-0.15.1' is not available
error: build log of '/nix/store/nz1bldx1m9dmfcmdyddld183g655ij58-eza-0.15.1.drv^*' is not available
error: build log of '/nix/store/6s5v8hrr6f9c79hhaq4d4wgxk4pq4hp0-eza-0.15.1-man' is not available
$ /nix/store/frs3bna4fwzacqfi7mi3zbcryx9pgwi4-nix-2.17.1/bin/nix-shell /home/glenda/.cache/nixpkgs-review/pr-263572-1/shell.nix --nix-path nixpkgs=/home/glenda/.cache/nixpkgs-review/pr-263572-1/nixpkgs nixpkgs-overlays=/tmp/tmpb8_xl8ii
this path will be fetched (1.08 MiB download, 6.87 MiB unpacked):
  /nix/store/5q96kfjc8bxwv89fw0fqczwr6083ny8n-bash-interactive-5.2-p15
copying path '/nix/store/5q96kfjc8bxwv89fw0fqczwr6083ny8n-bash-interactive-5.2-p15' from 'https://cache.nixos.org'...
```
