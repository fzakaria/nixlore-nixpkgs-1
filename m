From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump elmPackages
Date: Sat, 28 Sep 2024 09:22:02 +0000
Message-ID: <344866.rc1779451378@nixpkgs.nixlore.dev>
In-Reply-To: <344866.rc1779281484@nixpkgs.nixlore.dev>
References: <344866@nixpkgs.nixlore.dev> <344866.rc1779281484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344866#discussion_r1779451378
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/node/node-composition.nix b/pkgs/development/compilers/elm/packages/node/node-composition.nix
> @@ -8,7 +8,7 @@ let
>    nodeEnv = import ../../../../node-packages/node-env.nix {
>      inherit (pkgs) stdenv lib python2 runCommand writeTextFile writeShellScript;
>      inherit pkgs nodejs;
> -    libtool = if pkgs.stdenv.hostPlatform.isDarwin then pkgs.cctools or pkgs.darwin.cctools else null;
> +    libtool = if pkgs.stdenv.isDarwin then pkgs.cctools or pkgs.darwin.cctools else null;

Maybe because we used my mac to run the generation script. Could probably be reverted?
