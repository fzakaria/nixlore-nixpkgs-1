From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Run0
Date: Wed, 09 Jul 2025 16:41:43 +0000
Message-ID: <423642.rc2195482752@nixpkgs.nixlore.dev>
In-Reply-To: <423642.rc2193889559@nixpkgs.nixlore.dev>
References: <423642@nixpkgs.nixlore.dev> <423642.rc2193889559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423642#discussion_r2195482752
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -834,6 +835,11 @@ stdenv.mkDerivation (finalAttrs: {
>      ''
>      + lib.optionalString withSysusers ''
>        mv $out/lib/sysusers.d $out/example
> +    ''
> +    + lib.optionalString (!withRun0) ''
> +      if test -f $out/bin/run0; then
> +         unlink $out/bin/run0
> +      fi

Alternatively I could include a patch that removes the part of the meson scripts that make the symlink.
