From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.help2man: fix build
Date: Wed, 29 Jan 2025 12:55:02 +0000
Message-ID: <376919.rc1933828616@nixpkgs.nixlore.dev>
In-Reply-To: <376919.patch.5d3340a33f2b@nixpkgs.nixlore.dev>
References: <376919@nixpkgs.nixlore.dev> <376919.patch.5d3340a33f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376919#discussion_r1933828616
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/help2man/default.nix b/pkgs/development/python-modules/help2man/default.nix
> @@ -20,28 +20,35 @@ buildPythonPackage rec {
> [...]
> -    rev = version;
> +    tag = version;
>      hash = "sha256-BIDn+LQzBtDHUtFvIRL3NMXNouO3cMLibuYBoFtCUxI=";
>    };
>  
> +  patches = lib.optionals (!pythonOlder "3.13") [
> +    ./0001-python-3.13.patch
> +  ];

Please leave comments on what this patch does.
Also, could you submit it to upstream?
