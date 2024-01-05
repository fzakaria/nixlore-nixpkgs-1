From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] errands: init at 45.1.9
Date: Fri, 05 Jan 2024 19:31:20 +0000
Message-ID: <278951.rc1443299749@nixpkgs.nixlore.dev>
In-Reply-To: <278951.rc1443206056@nixpkgs.nixlore.dev>
References: <278951@nixpkgs.nixlore.dev> <278951.rc1443206056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278951#discussion_r1443299749
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/errands/default.nix b/pkgs/applications/misc/errands/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir $out
> +    ninja install
> +
> +    runHook postInstall
> +  '';

it doesn't work because `/nix/store/<hash>-pypa-install-hook/nix-support/setup-hook: line 8: pushd: dist: No such file or directory` and because `pypaInstallPhase` doesn't run `ninja install`
