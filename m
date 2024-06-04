From: "amyipdev" <amyipdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwalarmctl: init at 0.1.0
Date: Tue, 04 Jun 2024 06:20:52 +0000
Message-ID: <316279.rc1625414895@nixpkgs.nixlore.dev>
In-Reply-To: <316279.rc1623947848@nixpkgs.nixlore.dev>
References: <316279@nixpkgs.nixlore.dev> <316279.rc1623947848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316279#discussion_r1625414895
X-GitHub-Login: amyipdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pw/pwalarmctl/package.nix b/pkgs/by-name/pw/pwalarmctl/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "pwalarmd";
> +    rev = "v${version}";
> +    hash = "sha256-xoC1PtDQjkvoWb9x8A43ITo6xyYOv9hxH2pxiZBBvKI=";
> +  };
> +
> +  configurePhase = ''
> +    cargo check
> +  '';

@wegank ~~it appears checkPhase is a post-build thing for tests? if so then that is not what this is for.~~ *okay so it does run before installPhase but not sure if it's universal, and it very much obscures the point of what this is for, which if there was a generalized preInstallPhase this would communicate that better*. this is for building dependencies in the outside directory - least intensive workaround i can find to make it work as suggested by several forum articles

also #33599 -> https://github.com/NixOS/rfcs/pull/95 and https://discourse.nixos.org/t/nix-develop-and-checkphase/25707
