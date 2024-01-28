From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.oslo-log: Use a hook to run stestr tests
Date: Sun, 28 Jan 2024 18:15:25 +0000
Message-ID: <284113.rc1468913400@nixpkgs.nixlore.dev>
In-Reply-To: <284113.rc1468584299@nixpkgs.nixlore.dev>
References: <284113@nixpkgs.nixlore.dev> <284113.rc1468584299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284113#discussion_r1468913400
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swift/default.nix b/pkgs/development/python-modules/swift/default.nix
> @@ -63,21 +63,19 @@ buildPythonPackage rec {
> [...]
>      swiftclient
>    ];
>  
>    # a lot of tests currently fail while establishing a connection
>    doCheck = false;
>  
> -  checkPhase = ''
> +  preCheckPhase = ''

I would intuively use preCheck. 😅 If you don't mind, it would be nice to change that. I am at this point mainly waiting for someone to review the hook because I am not suprt confident that it is completely correct.
