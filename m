From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skopeo: fix cross compilaton
Date: Sat, 12 Jul 2025 14:24:23 +0000
Message-ID: <424254.rc2202689666@nixpkgs.nixlore.dev>
In-Reply-To: <424254.patch.949ccb68e525@nixpkgs.nixlore.dev>
References: <424254@nixpkgs.nixlore.dev> <424254.patch.949ccb68e525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424254#discussion_r2202689666
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skopeo/package.nix b/pkgs/by-name/sk/skopeo/package.nix
> @@ -51,17 +51,28 @@ buildGoModule rec {
> [...]
> -  '';
> +  buildPhase =
> +    ''
> +      runHook preBuild
> +      patchShebangs .
> +      make bin/skopeo docs
> +    ''
> +    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''

Context: https://github.com/containers/skopeo/blob/main/Makefile#L151
