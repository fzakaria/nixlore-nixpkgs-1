From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.wxpython: fix build
Date: Tue, 20 Aug 2024 12:07:51 +0000
Message-ID: <326142.rc1723200288@nixpkgs.nixlore.dev>
In-Reply-To: <326142.rc1722898310@nixpkgs.nixlore.dev>
References: <326142@nixpkgs.nixlore.dev> <326142.rc1722898310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326142#discussion_r1723200288
X-GitHub-Login: wegank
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

This ensures that `waf` is native to the build system (so that it can be run during the build phase), and not to the host system, in a cross-compilation context.
