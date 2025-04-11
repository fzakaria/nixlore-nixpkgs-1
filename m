From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fanctrl: init at 1.0.3; add nixos module
Date: Fri, 11 Apr 2025 15:45:34 +0000
Message-ID: <388514.rc2039824448@nixpkgs.nixlore.dev>
In-Reply-To: <388514.patch.43b1db710b28@nixpkgs.nixlore.dev>
References: <388514@nixpkgs.nixlore.dev> <388514.patch.43b1db710b28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388514#discussion_r2039824448
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fw/fw-fanctrl/package.nix b/pkgs/by-name/fw/fw-fanctrl/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  postInstall = ''
> +    mkdir -p $out/share/fw-fanctrl
> +    cp $src/src/fw_fanctrl/_resources/config.json $out/share/fw-fanctrl/config.json
> +    cp $src/services/system-sleep/fw-fanctrl-suspend $out/share/fw-fanctrl/fw-fanctrl-suspend
> +    substituteInPlace $out/share/fw-fanctrl/fw-fanctrl-suspend \
> +      --replace-fail '#!/bin/sh' '#!/usr/bin/env sh' \
> +      --replace-fail '/usr/bin/python3 "%PYTHON_SCRIPT_INSTALLATION_PATH%"' $out/bin/fw-fanctrl

makeWrapper/wrapProgram should be used instead I think
