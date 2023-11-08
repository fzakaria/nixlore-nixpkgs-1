From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.htmllistparse: init at 0.6.1
Date: Wed, 08 Nov 2023 15:24:30 +0000
Message-ID: <266267.rc1386797978@nixpkgs.nixlore.dev>
In-Reply-To: <266267.rc1386770273@nixpkgs.nixlore.dev>
References: <266267@nixpkgs.nixlore.dev> <266267.rc1386770273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266267#discussion_r1386797978
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5092,6 +5092,8 @@ self: super: with self; {
>  
>    htmllaundry = callPackage ../development/python-modules/htmllaundry { };
>  
> +  htmllistparse = callPackage ../development/python-modules/htmllistparse { };
> +

RFC 140 states that a limitation of it is that non-toplevel packages cannot be put into the structure yet (https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md#drawbacks). I am not aware of any consensus on where to put it yet.

Even if it was a standalone python application, it would still have to reside in the python-modules folder and be called from python-packages.nix; since it requires the pythonPackages callPackage to be used.
