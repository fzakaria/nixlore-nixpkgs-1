From: "vancluever" <vancluever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.keyutils: fix build
Date: Thu, 26 Oct 2023 19:11:10 +0000
Message-ID: <263500.rc1373697063@nixpkgs.nixlore.dev>
In-Reply-To: <263500.rc1373691400@nixpkgs.nixlore.dev>
References: <263500@nixpkgs.nixlore.dev> <263500.rc1373691400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263500#discussion_r1373697063
X-GitHub-Login: vancluever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyutils/default.nix b/pkgs/development/python-modules/keyutils/default.nix
> @@ -16,7 +16,12 @@ buildPythonPackage rec {
>      substituteInPlace setup.py --replace '"pytest-runner"' ""
>    '';
>  
> +  postConfigure = ''
> +    cython keyutils/_keyutils.pyx
> +  '';

Testing this one right now as the code is already there and just needs to be re-generated properly; this would be fixed upstream but that project has been archived and as mentioned in #263482 there's no fork. Will fix to `preBuild` if need be.
