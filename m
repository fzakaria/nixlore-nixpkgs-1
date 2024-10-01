From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/repart-image: pass partition attrs to builder instead of JSON file
Date: Tue, 01 Oct 2024 08:51:06 +0000
Message-ID: <345524.rc1782385025@nixpkgs.nixlore.dev>
In-Reply-To: <345524.patch.93c61c1e58dd@nixpkgs.nixlore.dev>
References: <345524@nixpkgs.nixlore.dev> <345524.patch.93c61c1e58dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345524#discussion_r1782385025
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-verity-store.nix b/nixos/modules/image/repart-verity-store.nix
> @@ -194,6 +193,24 @@ in
>                  chmod +w ${config.image.repart.imageFileBasename}.raw
>                '';
>  
> +              # replace "TBD" with the original roothash values
> +              preInstall = ''

Shouldn't the second derivation already return a repart-output.json that contains the final values?
