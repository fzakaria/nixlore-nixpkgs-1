From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octodns: init at 1.4.0
Date: Tue, 31 Oct 2023 11:32:34 +0000
Message-ID: <261266.rc1377444859@nixpkgs.nixlore.dev>
In-Reply-To: <261266.patch.b063d25df60d@nixpkgs.nixlore.dev>
References: <261266@nixpkgs.nixlore.dev> <261266.patch.b063d25df60d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261266#discussion_r1377444859
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -823,6 +823,13 @@ with pkgs;
>  
>    oauth2c = callPackage ../tools/security/oauth2c { };
>  
> +  octodns = python3Packages.callPackage ../tools/networking/octodns { };
> +
> +  octodns-providers = recurseIntoAttrs {
> +    hetzner = python3Packages.callPackage ../tools/networking/octodns-providers/hetzner { };
> +    powerdns = python3Packages.callPackage ../development/python-modules/octodns-powerdns { };

The derivation path is off.
