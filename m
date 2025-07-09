From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Run0
Date: Wed, 09 Jul 2025 02:41:39 +0000
Message-ID: <423642.rc2193889559@nixpkgs.nixlore.dev>
In-Reply-To: <423642.patch.0969c56af92a@nixpkgs.nixlore.dev>
References: <423642@nixpkgs.nixlore.dev> <423642.patch.0969c56af92a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423642#discussion_r2193889559
X-GitHub-Login: SigmaSquadron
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

I did something similar with Xen's FLASK security module, and it is incredibly messy. Let us not delete binaries after they've been built from derivations.
