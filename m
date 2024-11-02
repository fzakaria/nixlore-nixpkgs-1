From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: don't depend on setup hooks' bash eval
Date: Sat, 02 Nov 2024 23:41:26 +0000
Message-ID: <352976.rc1826872853@nixpkgs.nixlore.dev>
In-Reply-To: <352976.rc1826637037@nixpkgs.nixlore.dev>
References: <352976@nixpkgs.nixlore.dev> <352976.rc1826637037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352976#discussion_r1826872853
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numcodecs/default.nix b/pkgs/development/python-modules/numcodecs/default.nix
> @@ -54,7 +54,7 @@ buildPythonPackage rec {
>      msgpack
>    ];
>  
> -  pytestFlagsArray = [ "$out/${python.sitePackages}/numcodecs" ];
> +  preCheck = "cd $out";

After reading through that ticket, I conclude that `cd $out` like that is a common enough pattern to justify using it here. To fix this pattern, the change proposed in #255262 would have to be done, but that's a lot bigger of a task.

I think this is still a step in the right direction, because we go away from bash eval in `pytestFlagsArray`.

WDYT @ShamrockLee?
