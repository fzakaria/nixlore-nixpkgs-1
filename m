From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update Nvidia/Mellanox Packages 2025-06-07
Date: Wed, 09 Jul 2025 09:08:04 +0000
Message-ID: <423129.rc2194483423@nixpkgs.nixlore.dev>
In-Reply-To: <423129.rc2192820180@nixpkgs.nixlore.dev>
References: <423129@nixpkgs.nixlore.dev> <423129.rc2192820180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423129#discussion_r2194483423
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bf/bfscripts/package.nix b/pkgs/by-name/bf/bfscripts/package.nix
> @@ -36,19 +38,24 @@ let
> [...]
>    buildInputs = [
>      python3
>    ];
>  
> +  nativeBuildInputs = [
> +    git
> +    rpm
> +  ];

I looked at the build output and saw these lines:
```
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: SHELL=/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash
/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash: line 1: rpmspec: command not found
/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash: line 1: rpmspec: command not found
/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash: line 1: git: command not found
make: Nothing to be done for 'all'.
Running phase: installPhase
Running phase: fixupPhase
```
Just added for increased confidence, that nothing breaks in a subtle way.
