From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] clevis: 19 -> 20
Date: Wed, 12 Jun 2024 20:55:51 +0000
Message-ID: <294314.rc1637077499@nixpkgs.nixlore.dev>
In-Reply-To: <294314.rc1530683527@nixpkgs.nixlore.dev>
References: <294314@nixpkgs.nixlore.dev> <294314.rc1530683527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294314#discussion_r1637077499
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clevis/package.nix b/pkgs/by-name/cl/clevis/package.nix
> @@ -67,24 +72,43 @@ stdenv.mkDerivation rec {
> [...]
> +      tpm2-tools
> +    ];
> +    # We wrap the main clevis binary entrypoint - but not the sub-command
> +    # binaries
> +  in ''
> +    patchShebangs --host $out/bin/clevis
> +    wrapProgram $out/bin/clevis \
> +      --prefix PATH ':' "${binPath}:${placeholder "out"}/bin"

> Can't placeholder "out" be added to makeBinPath, too?

From my experience it can't.
