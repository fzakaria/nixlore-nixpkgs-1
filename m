From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: fix compiler selection
Date: Sun, 27 Apr 2025 06:13:09 +0000
Message-ID: <402198.rc2062383201@nixpkgs.nixlore.dev>
In-Reply-To: <402198.patch.c2420281d2c0@nixpkgs.nixlore.dev>
References: <402198@nixpkgs.nixlore.dev> <402198.patch.c2420281d2c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402198#discussion_r2062383201
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -222,23 +222,69 @@ let
>          buildPhase = ''
>            export buildRoot="''${buildRoot:-build}"
>  
> +          export HOSTCC=${lib.getExe' buildPackages.stdenv.cc "${buildPackages.stdenv.cc.targetPrefix}cc"}

This needs to be lifted somewhere, and reused. We can't have this in two places at once and risk getting out of sync.
