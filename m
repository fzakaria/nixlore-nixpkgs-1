From: "giodamelio" <giodamelio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] little_boxes: init at 1.10.0
Date: Mon, 18 Mar 2024 23:03:57 +0000
Message-ID: <296973.rc1529426433@nixpkgs.nixlore.dev>
In-Reply-To: <296973.rc1529076231@nixpkgs.nixlore.dev>
References: <296973@nixpkgs.nixlore.dev> <296973.rc1529076231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296973#discussion_r1529426433
X-GitHub-Login: giodamelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/little_boxes/package.nix b/pkgs/by-name/li/little_boxes/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    hash = "sha256-Quh09K5meiA39ih/orJWF2WfkuZdymxub1dZvns/q3E=";
> +  };
> +
> +  cargoVendorDir = "vendor";
> +
> +  # Install manpages/completions
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = ''

Ya, I tried to do that initially, but there is no easy way that I could find to provide a the manpages/completions while also leaving the source for Nix to build.

It seems like it will end up as a script either way, and I would prefer to have in the Nix side where there is good tooling vs a one off shell script to build a better source for the Nix package.
