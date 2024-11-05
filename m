From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marytts: init at 5.2.1-unstable-2024-10-09, nixos/marytts: init
Date: Tue, 05 Nov 2024 12:34:00 +0000
Message-ID: <351933.rc1829276499@nixpkgs.nixlore.dev>
In-Reply-To: <351933.rc1824523435@nixpkgs.nixlore.dev>
References: <351933@nixpkgs.nixlore.dev> <351933.rc1824523435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351933#discussion_r1829276499
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marytts/package.nix b/pkgs/by-name/ma/marytts/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ];
> +
> +  mitmCache = gradle_7.fetchDeps {
> +    inherit (finalAttrs) pname;
> +    data = ./deps.json;
> +  };
> +
> +  __darwinAllowLocalNetworking = true;

IIRC This is required for the MITM cache to work at all on Darwin — see https://nixos.org/manual/nixpkgs/unstable/#building-a-gradle-package. I don't fully trust that the manual is completely accurate about this, but judging by how the MITM cache works (i.e. by intercepting and faking network requests) I wouldn't be surprised that this is still required
