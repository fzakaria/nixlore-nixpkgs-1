From: "jwijenbergh" <jwijenbergh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libeduvpn-common: 1.2.1 -> 2.0.1 and eduvpn-client: 4.2.1 -> 4.3.0
Date: Wed, 05 Jun 2024 13:25:13 +0000
Message-ID: <317385.rc1627782339@nixpkgs.nixlore.dev>
In-Reply-To: <317385.rc1627336089@nixpkgs.nixlore.dev>
References: <317385@nixpkgs.nixlore.dev> <317385.rc1627336089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317385#discussion_r1627782339
X-GitHub-Login: jwijenbergh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/eduvpn-client/package.nix b/pkgs/by-name/ed/eduvpn-client/package.nix
> @@ -38,7 +40,12 @@ python3Packages.buildPythonApplication rec {
>      setuptools
>    ];
>  
> -  patches = [ ./nix-python-prefix.patch ];

I am thinking to do that but that breaks pip and local installs (git checkouts running `python3 -m eduvpn.ui`). So I would have to patch the pip package and add a script to run it locally with a patch. There's probably a correct way to do this but every time I lookup something about python packaging I get more and more confused
