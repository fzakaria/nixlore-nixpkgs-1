From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pmix_5: init at 5.0.1, {ucx,ucc,openmpi}: add rocm support
Date: Tue, 17 Oct 2023 01:28:27 +0000
Message-ID: <261315.rc1361409847@nixpkgs.nixlore.dev>
In-Reply-To: <261315.rc1360914393@nixpkgs.nixlore.dev>
References: <261315@nixpkgs.nixlore.dev> <261315.rc1360914393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261315#discussion_r1361409847
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12440,17 +12444,73 @@ with pkgs;
> [...]
> +    rocmSupport = false;
> +    ucx = ucx-cuda;
> +    ucc = ucc-cuda;
> +  };
>  
> -  outils = callPackage ../tools/misc/outils { };
> +  # We need to use the 5.0.x branch until it is released
> +  openmpi-rocm = (openmpi.overrideAttrs (final: prev: {

A separate file like pmix may be for the best. I kind of threw these overrides together.
