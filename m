From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.term-image: fix build
Date: Sun, 17 Nov 2024 12:25:00 +0000
Message-ID: <356680.rc1845442588@nixpkgs.nixlore.dev>
In-Reply-To: <356680.rc1845401124@nixpkgs.nixlore.dev>
References: <356680@nixpkgs.nixlore.dev> <356680.rc1845401124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356680#discussion_r1845442588
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/term-image/default.nix b/pkgs/development/python-modules/term-image/default.nix
> @@ -35,6 +35,12 @@ buildPythonPackage rec {
>      urwid = [ urwid ];
>    };
>  
> +  nativeBuildInputs = [
> +    pythonRelaxDepsHook
> +  ];

Oh, thanks, fixed.

The [manual section](https://nixos.org/manual/nixpkgs/stable/#using-pythonrelaxdepshook) doesn’t mention that and it’s always added to `nativeBuildInputs` in the examples. Should the manual be updated?
