From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bombsquad: init at 1.7.34
Date: Mon, 13 May 2024 08:54:08 +0000
Message-ID: <309886.rc1598112485@nixpkgs.nixlore.dev>
In-Reply-To: <309886.patch.022ab91f56c9@nixpkgs.nixlore.dev>
References: <309886@nixpkgs.nixlore.dev> <309886.patch.022ab91f56c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309886#discussion_r1598112485
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bombsquad/package.nix b/pkgs/by-name/bo/bombsquad/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    .${targetPlatform.system} or (throw "${targetPlatform.system} is unsupported.");
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "bombsquad";
> +  version = "1.7.34";
> +  sourceRoot = ".";
> +  src = fetchurl {
> +    url = "https://files.ballistica.net/bombsquad/builds/${archive.name}_${finalAttrs.version}.tar.gz";

This URL goes bad after a new release of the game. See the (newly created) discussion thread here: https://github.com/efroemling/ballistica/discussions/697
