From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dsnet: init at 0.8.1, nixos/dsnet: init
Date: Sun, 01 Jun 2025 21:29:50 +0000
Message-ID: <408421.rc2119601183@nixpkgs.nixlore.dev>
In-Reply-To: <408421.patch.eb01e02bd5c9@nixpkgs.nixlore.dev>
References: <408421@nixpkgs.nixlore.dev> <408421.patch.eb01e02bd5c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408421#discussion_r2119601183
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dsnet/package.nix b/pkgs/by-name/ds/dsnet/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ldflags = [
> +    "-w"
> +    "-s"
> +    "-X github.com/naggie/dsnet.VERSION=${finalAttrs.version}"
> +    "-X github.com/naggie/dsnet.GIT_COMMIT=v${finalAttrs.src.tag}"
> +  ];
> +
> +  meta = with lib; {

`with lib;` obscures variable references and introduces unclear scoping rules. Prefer prefixing each variable individually
