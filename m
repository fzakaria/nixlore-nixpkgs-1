From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] [DO NOT MERGE] Temporary Plasma 6 integration branch
Date: Thu, 23 Nov 2023 14:34:12 +0000
Message-ID: <266868.rc1403464893@nixpkgs.nixlore.dev>
In-Reply-To: <266868.patch.834c685ee558@nixpkgs.nixlore.dev>
References: <266868@nixpkgs.nixlore.dev> <266868.patch.834c685ee558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266868#discussion_r1403464893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qca/default.nix b/pkgs/development/libraries/qca/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    (lib.cmakeBool "QT6" isQt6)
> +    # tricks CMake into using this CA bundle file if it is not accessible (in a sandbox)
> +    "-Dqca_CERTSTORE=/etc/ssl/certs/ca-certificates.crt"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Qt Cryptographic Architecture";
> +    homepage = "http://delta.affinix.com/qca";

That isn't resolving and using a repo that is unmaintained for 10 (!) years for crypto sounds like a gigantic red flag.
