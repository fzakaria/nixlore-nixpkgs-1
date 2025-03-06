From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.eventlet: use libredirect.hook
Date: Thu, 06 Mar 2025 10:09:55 +0000
Message-ID: <385610.rc1983071335@nixpkgs.nixlore.dev>
In-Reply-To: <385610.rc1982760744@nixpkgs.nixlore.dev>
References: <385610@nixpkgs.nixlore.dev> <385610.rc1982760744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385610#discussion_r1983071335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eventlet/default.nix b/pkgs/development/python-modules/eventlet/default.nix
> @@ -43,16 +43,17 @@ buildPythonPackage rec {
> [...]
> +    libredirect.hook
> +    pytestCheckHook
> +  ];
>  
> -  # libredirect is not available on darwin
>    # tests hang on pypy indefinitely
> -  doCheck = !stdenv.hostPlatform.isDarwin && !isPyPy;
> +  doCheck = !isPyPy;

I thought that was because of libredirect which was thought to not work with Darwin. Let me do a follow up.
