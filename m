From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/installer: spring cleaning
Date: Wed, 03 Apr 2024 10:16:22 +0000
Message-ID: <300757.rc1549419332@nixpkgs.nixlore.dev>
In-Reply-To: <300757.patch.15d95c7b7451@nixpkgs.nixlore.dev>
References: <300757@nixpkgs.nixlore.dev> <300757.patch.15d95c7b7451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300757#discussion_r1549419332
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -80,38 +80,26 @@ let
> [...]
> +        target.wait_for_unit("multi-user.target")
> +      '';
>      in if !isEfi && !pkgs.stdenv.hostPlatform.isx86 then ''
> -      machine.succeed("true")
> +      pass
>      '' else ''
>        import os
>        import subprocess

This has to be inside the  `${optionalString clevisTest ''` block otherwise all non-clevis tests complain about unused import.
