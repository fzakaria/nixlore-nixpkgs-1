From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pyregion: 2.1.1 -> 2.2.0; fix darwin build
Date: Mon, 27 Nov 2023 09:10:37 +0000
Message-ID: <270042.rc1405850366@nixpkgs.nixlore.dev>
In-Reply-To: <270042.patch.83263612a9f1@nixpkgs.nixlore.dev>
References: <270042@nixpkgs.nixlore.dev> <270042.patch.83263612a9f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270042#discussion_r1405850366
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyregion/default.nix b/pkgs/development/python-modules/pyregion/default.nix
> @@ -3,73 +3,73 @@
> [...]
> -  postPatch = ''
> -    substituteInPlace setup.cfg --replace "auto_use = True" "auto_use = False"
> -  '';
> -
> -  # Tests must be run in the build directory
>    preCheck = ''
> -    pushd build/lib.*
> +    pushd "$(mktemp -d)"

Can you comment on this? I thought that the test had to run in the build directory, but instead this creates a temporary directory and run the tests inside it.
