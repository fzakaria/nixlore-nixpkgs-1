From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-ge-bin: Automate switching to new GE-Proton version after update
Date: Sun, 10 Nov 2024 22:19:23 +0000
Message-ID: <355066.rc1835796410@nixpkgs.nixlore.dev>
In-Reply-To: <355066.patch.95be31c1bebf@nixpkgs.nixlore.dev>
References: <355066@nixpkgs.nixlore.dev> <355066.patch.95be31c1bebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355066#discussion_r1835796410
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
> @@ -25,7 +25,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +    mkdir $steamcompattool
> +    ln -s $src/* $steamcompattool
> +    rm $steamcompattool/{compatibilitytool.vdf,proton,version}
> +    cp $src/{compatibilitytool.vdf,proton,version} $steamcompattool
> +
> +    sed -i -r 's|GE-Proton[0-9]*-[0-9]*|GE-Proton|' $steamcompattool/compatibilitytool.vdf
> +    sed -i -r 's|GE-Proton[0-9]*-[0-9]*|GE-Proton|' $steamcompattool/proton
> +    sed -i -r 's|GE-Proton[0-9]*-[0-9]*|GE-Proton|' $steamcompattool/version

I tested modifying the version in `$steamcompattool/version`, and it doesn't seem to invalidate the currently selected proton version.

So, line 35 seems unnecessary; moreover, MangoHud can display the currently active proton version by reading it from `$steamcompattool/version`. With line 35, it would still indicate that proton-ge is used, but not it's version.
