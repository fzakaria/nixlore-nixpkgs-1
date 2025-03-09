From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unicorn: 2.1.1 -> 2.1.3
Date: Sun, 09 Mar 2025 14:28:10 +0000
Message-ID: <381926.rc1986337321@nixpkgs.nixlore.dev>
In-Reply-To: <381926.patch.355ad3b1e189@nixpkgs.nixlore.dev>
References: <381926@nixpkgs.nixlore.dev> <381926.patch.355ad3b1e189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381926#discussion_r1986337321
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unicorn/default.nix b/pkgs/development/python-modules/unicorn/default.nix
> @@ -32,17 +35,17 @@ buildPythonPackage rec {
> [...]
>  
> -    mv unicorn unicorn.hidden
> -    patchShebangs sample_*.py shellcode.py
> -    sh -e sample_all.sh
> -
> -    runHook postCheck
> -  '';
> +  disabledTests = lib.optionals stdenv.hostPlatform.isx86_64 [ "test_i386" ];

I think you meant to do the inverse of this?

And you can probably include 32bit by using `isx86` instead.
