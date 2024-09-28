From: "eklairs" <eklairs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlock: init at 1.0.0
Date: Sat, 28 Sep 2024 15:22:25 +0000
Message-ID: <344896.rc1779650841@nixpkgs.nixlore.dev>
In-Reply-To: <344896.rc1779496608@nixpkgs.nixlore.dev>
References: <344896@nixpkgs.nixlore.dev> <344896.rc1779496608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344896#discussion_r1779650841
X-GitHub-Login: eklairs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlock/package.nix b/pkgs/by-name/tl/tlock/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    "scripts"
> +  ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/eklairs/tlock/tlock-internal/constants.VERSION=v${version}"
> +  ];

Yes, they are.
1. `-s` and `-w` are used to reduce the size of the resulting binary
2. `"-X github.com/eklairs/tlock/tlock-internal/constants.VERSION=v${version}"` is used to override the value of a constant during time with the version of the package (which is then used internally to show the package version)
