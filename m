From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Sat, 28 Dec 2024 01:58:21 +0000
Message-ID: <368404.rc1898774886@nixpkgs.nixlore.dev>
In-Reply-To: <368404.rc1898725231@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.rc1898725231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898774886
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +  ];
> +
> +  dontConfigure = true;
> +  # doCheck is set to false because unit tests currently fail inside the Nix sandbox.
> +  doCheck = false;
> +  doInstallCheck = true;
> +
> +  deps = callPackage ./deps.nix { name = "${finalAttrs.pname}-cache-${finalAttrs.version}"; };

It's a zig2nix issue. I wouldn't worry too much about it and would just instead report it to zig2nix itself
