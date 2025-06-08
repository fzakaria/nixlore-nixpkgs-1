From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlModules.PerconaToolkit: 3.2.0 -> 3.7.0
Date: Sun, 08 Jun 2025 12:32:31 +0000
Message-ID: <399080.rc2134674188@nixpkgs.nixlore.dev>
In-Reply-To: <399080.patch.8146a3cd564b@nixpkgs.nixlore.dev>
References: <399080@nixpkgs.nixlore.dev> <399080.patch.8146a3cd564b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399080#discussion_r2134674188
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/Percona-Toolkit/default.nix b/pkgs/development/perl-modules/Percona-Toolkit/default.nix
> @@ -7,30 +7,61 @@
> [...]
> +    git
>    ];
>  
> +  postPatch = ''
> +    cp -r --reflink=auto ${goDeps} vendor
> +    chmod -R u+rw vendor
> +    substituteInPlace src/go/Makefile \
> +      --replace "go get ./..." "echo 'Skipping go get due to offline build'"

Replace to `--replace-fail`?
