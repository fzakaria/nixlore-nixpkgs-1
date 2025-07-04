From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages: remove --replace in some non-trivial cases
Date: Fri, 04 Jul 2025 14:15:46 +0000
Message-ID: <422428.rc2185482642@nixpkgs.nixlore.dev>
In-Reply-To: <422428.patch.c561071a0d60@nixpkgs.nixlore.dev>
References: <422428@nixpkgs.nixlore.dev> <422428.patch.c561071a0d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422428#discussion_r2185482642
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cocotb/default.nix b/pkgs/development/python-modules/cocotb/default.nix
> @@ -26,25 +25,9 @@ buildPythonPackage rec {
> [...]
> -      cocotb/share/makefiles/simulators/Makefile.*
> -    do
> -      substituteInPlace $f --replace 'shell which' 'shell command -v'
> -    done
> -
> -    # remove circular dependency cocotb-bus from setup.py
> -    substituteInPlace setup.py --replace "'cocotb-bus<1.0'" ""
> -  '';

postPatch could be removed because the things in it have been upstreamed/fixed
