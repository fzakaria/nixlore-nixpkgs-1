From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-net-utils: init at 2.5.4
Date: Mon, 11 Nov 2024 02:51:51 +0000
Message-ID: <355111.rc1835895815@nixpkgs.nixlore.dev>
In-Reply-To: <355111.patch.a91bb2b5cd20@nixpkgs.nixlore.dev>
References: <355111@nixpkgs.nixlore.dev> <355111.patch.a91bb2b5cd20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355111#discussion_r1835895815
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amazon-ec2-net-utils/package.nix b/pkgs/by-name/am/amazon-ec2-net-utils/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    "man"
> +  ];
> +
> +  # See https://github.com/amazonlinux/amazon-ec2-net-utils/blob/v2.5.1/GNUmakefile#L26-L37.
> +  installPhase = ''
> +    mkdir $out
> +
> +    for file in bin/*.sh; do

Maybe we should be explicit about the executables and udev rules so that if a new one is added, we aren't accidentally including it without patching.

Unfortunately, we can't really run tests on this package nor its systemd units since it requires an EC2 instance (need IMDS).
