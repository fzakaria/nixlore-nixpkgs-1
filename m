From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.wxpython: fix build
Date: Tue, 20 Aug 2024 08:23:18 +0000
Message-ID: <326142.rc1722898310@nixpkgs.nixlore.dev>
In-Reply-To: <326142.patch.441304966497@nixpkgs.nixlore.dev>
References: <326142@nixpkgs.nixlore.dev> <326142.patch.441304966497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326142#discussion_r1722898310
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

This is the first time I've ever seen `buildPackages`. Can you teach me what it's for (or more importantly, why we're using it here)? Why is this preferable to adding `waf` to the top? Is this a trick to reach "above/past" the python package set into the top level package set?
