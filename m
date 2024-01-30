From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brlcad: 7.34.2 -> 7.38.2
Date: Tue, 30 Jan 2024 16:34:08 +0000
Message-ID: <279705.rc1471568034@nixpkgs.nixlore.dev>
In-Reply-To: <279705.rc1469765139@nixpkgs.nixlore.dev>
References: <279705@nixpkgs.nixlore.dev> <279705.rc1469765139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279705#discussion_r1471568034
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/brlcad/default.nix b/pkgs/applications/graphics/brlcad/default.nix
> @@ -36,9 +38,21 @@ stdenv.mkDerivation rec {
> [...]
> +  env.NIX_CFLAGS_COMPILE = toString [
> +    # Needed with GCC 12
> +    "-Wno-error=array-bounds"
> +  ];
> +
> +  postInstall = ''
> +    echo "----------------------------------------------------"
> +    patchelf --print-rpath "$out/bin/tclsh"

After a never ending `bisect`, I ended up finding the culprit:
https://github.com/BRL-CAD/brlcad/commit/fbdbf042b2db4c7d46839a17bbf4985cdb81f0ae
@SuperSandro2000 do you know what to do in this case ?
