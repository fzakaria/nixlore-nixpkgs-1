From: "jwijenbergh" <jwijenbergh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libeduvpn-common: 1.2.1 -> 2.0.1 and eduvpn-client: 4.2.1 -> 4.3.0
Date: Wed, 05 Jun 2024 09:16:59 +0000
Message-ID: <317385.rc1627336089@nixpkgs.nixlore.dev>
In-Reply-To: <317385.patch.a0840027a1a6@nixpkgs.nixlore.dev>
References: <317385@nixpkgs.nixlore.dev> <317385.patch.a0840027a1a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317385#discussion_r1627336089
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

I think it's best to keep this patch in as it ensures the right directory is always used for the client's data files. By default we loop through some options, e.g. if you have it installed locally, through pip, deb etc
