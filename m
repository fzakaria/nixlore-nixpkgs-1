From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.wxpython: fix build
Date: Tue, 20 Aug 2024 14:51:57 +0000
Message-ID: <326142.rc1723461215@nixpkgs.nixlore.dev>
In-Reply-To: <326142.rc1722898310@nixpkgs.nixlore.dev>
References: <326142@nixpkgs.nixlore.dev> <326142.rc1722898310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326142#discussion_r1723461215
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxpython/4.2.nix b/pkgs/development/python-modules/wxpython/4.2.nix
> @@ -61,6 +60,13 @@ buildPythonPackage rec {
>      })
>    ];
>  
> +  # https://github.com/wxWidgets/Phoenix/issues/2575
> +  postPatch = ''
> +    ln -s ${lib.getExe buildPackages.waf} bin/waf

Ah, that makes sense, and feels like something I've probably gotten wrong in every derivation I've written 😞
