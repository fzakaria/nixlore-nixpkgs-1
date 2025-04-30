From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitSetupHook: init
Date: Wed, 30 Apr 2025 07:47:45 +0000
Message-ID: <402320.rc2068082185@nixpkgs.nixlore.dev>
In-Reply-To: <402320@nixpkgs.nixlore.dev>
References: <402320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402320#discussion_r2068082185
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/commitizen/default.nix b/pkgs/development/python-modules/commitizen/default.nix
> @@ -80,16 +84,6 @@ buildPythonPackage rec {
> [...]
> -  # The tests require a functional git installation
> -  # which requires a valid HOME directory.
> -  preCheck = ''
> -    export HOME="$(mktemp -d)"
> -
> -    git config --global user.name "Nix Builder"
> -    git config --global user.email "nix-builder@nixos.org"
> -    git init .

This part is not done by the hook. Not sure if it was actually load bearing?
