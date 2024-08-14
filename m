From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarsnapper: drop nose dependency
Date: Wed, 14 Aug 2024 22:54:50 +0000
Message-ID: <334462.rc1717639083@nixpkgs.nixlore.dev>
In-Reply-To: <334462.patch.303f998cbb4c@nixpkgs.nixlore.dev>
References: <334462@nixpkgs.nixlore.dev> <334462.patch.303f998cbb4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334462#discussion_r1717639083
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/tarsnapper/default.nix b/pkgs/tools/backup/tarsnapper/default.nix
> @@ -35,23 +39,16 @@ python3Packages.buildPythonApplication rec {
>      pexpect
>    ];
>  
> -  doCheck = python3Packages.pythonOlder "3.12";
> +  # Remove standard module argparse from requirements
> +  pythonRemoveDeps = [ "argparse" ];

I'd prefer not moving this block, but that's minor.
