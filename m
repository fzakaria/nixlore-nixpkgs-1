From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Run0
Date: Wed, 09 Jul 2025 16:14:15 +0000
Message-ID: <423642.rc2195433796@nixpkgs.nixlore.dev>
In-Reply-To: <423642.rc2193889559@nixpkgs.nixlore.dev>
References: <423642@nixpkgs.nixlore.dev> <423642.rc2193889559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423642#discussion_r2195433796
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

Well its actually just a symlink, but unfortunately the systemd meson script doesnt offer an option to disable its creation. We would need to do this as if a user were running run0 without the module, it would simply not work, return a non-zero exit code and have no other error message (except in journalctl). So we either need to unlink it, or make it print an error message in some way.
