From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: use top-level cctools
Date: Thu, 18 Jul 2024 12:04:05 +0000
Message-ID: <328077.rc1682721304@nixpkgs.nixlore.dev>
In-Reply-To: <328077.rc1682351241@nixpkgs.nixlore.dev>
References: <328077@nixpkgs.nixlore.dev> <328077.rc1682351241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328077#discussion_r1682721304
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/base16-builder/node-packages.nix b/pkgs/misc/base16-builder/node-packages.nix
> @@ -12,7 +12,7 @@ let
>    nodeEnv = import ../../development/node-packages/node-env.nix {
>      inherit (pkgs) stdenv lib python2 runCommand writeTextFile writeShellScript;
>      inherit pkgs nodejs;
> -    libtool = if pkgs.stdenv.isDarwin then pkgs.darwin.cctools else null;
> +    libtool = if pkgs.stdenv.isDarwin then pkgs.cctools or pkgs.darwin.cctools else null;

> Also don't we trigger the alias everytime unless people have aliases turned off locally?

Aren’t they disabled in the ofborg checks, meaning eval will fail unless the aliases aren’t used?
