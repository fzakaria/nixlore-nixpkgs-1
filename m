From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dopewars: init at 1.6.2
Date: Fri, 26 Jan 2024 22:51:51 +0000
Message-ID: <281805.rc1468218749@nixpkgs.nixlore.dev>
In-Reply-To: <281805.patch.cd1d4f62bc53@nixpkgs.nixlore.dev>
References: <281805@nixpkgs.nixlore.dev> <281805.patch.cd1d4f62bc53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281805#discussion_r1468218749
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dopewars/package.nix b/pkgs/by-name/do/dopewars/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "benmwebb";
> +    repo = "dopewars";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-CpgqRYmrfOFxhC7yAS2OqRBi4r3Vesq3+7a0q5rc3vM=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config autoconf automake curl ];
> +  buildInputs = [ gtk3 ncurses ];

libcurl is needed at runtime to run programs linked with it
```suggestion
  nativeBuildInputs = [ pkg-config autoconf automake makeWrapper ];
  buildInputs = [ curl gtk3 ncurses ];
```
