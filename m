From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiosonos: init at 0.1.9
Date: Sun, 23 Mar 2025 01:54:59 +0000
Message-ID: <392060.rc2008990634@nixpkgs.nixlore.dev>
In-Reply-To: <392060.rc2008989075@nixpkgs.nixlore.dev>
References: <392060@nixpkgs.nixlore.dev> <392060.rc2008989075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392060#discussion_r2008990634
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosonos/default.nix b/pkgs/development/python-modules/aiosonos/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "aiosonos"
> +    "aiosonos.api"
> +  ];
> +
> +  meta = with lib; {

I mean logically it makes sense. Using `with` brings into evaluation context everything that is a child to `lib`. So now, `nix` not only has to search through its normal evaluation context, but also all the functions and attrs under `lib`. All of this to simply save a few characters in `meta` is not worth it. Plus, while we do not have a formal/written nix coding style standards document, this is the new standard and others are enforcing it like Gaetan Lepage.
