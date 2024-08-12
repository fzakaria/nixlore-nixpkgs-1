From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.numpy-groupies: init at 0.11.2
Date: Mon, 12 Aug 2024 01:27:08 +0000
Message-ID: <332158.rc1713102734@nixpkgs.nixlore.dev>
In-Reply-To: <332158.patch.e320b6a3e010@nixpkgs.nixlore.dev>
References: <332158@nixpkgs.nixlore.dev> <332158.patch.e320b6a3e010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332158#discussion_r1713102734
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy-groupies/default.nix b/pkgs/development/python-modules/numpy-groupies/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    pytestCheckHook
> +    numba
> +    pandas
> +  ];
> +
> +  pythonImportsCheck = [ "numpy_groupies" ];
> +
> +  passthru.updateScript = gitUpdater { tagPrefix = "v"; };

This update script doesn't eval, which broke part of the `nixpkgs-update` bot that tries to run every updateScript.

```
$ nix-shell maintainers/scripts/update.nix --argstr package python3Packages.numpy-groupies
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'nixpkgs-update-script'
         whose name attribute is located at /home/zowoq/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:334:7

       … while evaluating attribute 'shellHook' of derivation 'nixpkgs-update-script'

         at /home/zowoq/nixpkgs/maintainers/scripts/update.nix:229:3:

          228|   '';
          229|   shellHook = ''
             |   ^
          230|     unset shellHook # do not contaminate nested shells

       error: function 'anonymous lambda' called with unexpected argument 'tagPrefix'

       at /home/zowoq/nixpkgs/pkgs/common-updater/git-updater.nix:6:1:

            5|
            6| { pname ? null
             | ^
            7| , version ? null

```
