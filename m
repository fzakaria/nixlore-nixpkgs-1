From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.immunotation: cache external URLs
Date: Mon, 20 May 2024 20:34:26 +0000
Message-ID: <307071.rc1607248356@nixpkgs.nixlore.dev>
In-Reply-To: <307071.rc1606124568@nixpkgs.nixlore.dev>
References: <307071@nixpkgs.nixlore.dev> <307071.rc1606124568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307071#discussion_r1607248356
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1318,6 +1318,43 @@ let
> [...]
> +        url = "https://services.healthtech.dtu.dk/services/NetMHCpan-4.1/allele.list";
> +        hash = "sha256-CRZ+0uHzcq5zK5eONucAChXIXO8tnq5sSEAS80Z7jhg=";
> +      };
> +
> +      MHCII40alleleList = fetchurl {
> +        url = "https://services.healthtech.dtu.dk/services/NetMHCIIpan-4.0/alleles_name.list";
> +        hash = "sha256-K4Ic2NUs3P4IkvOODwZ0c4Yh8caex5Ih0uO5jXRHp40=";
> +      };

The database is not updated very frequently, last update was in 2020. But even when they do update it, you can still access the previous versions. For example, https://services.healthtech.dtu.dk/services/NetMHCIIpan-3.2/alleles_name.list, from 2018. So as long as the server is alive, I don't see a need to point to web archive.
