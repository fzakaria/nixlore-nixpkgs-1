From: "boogiewoogit" <boogiewoogit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-ge-bin: Automate switching to new GE-Proton version after update
Date: Sun, 10 Nov 2024 22:32:10 +0000
Message-ID: <355066.rc1835800191@nixpkgs.nixlore.dev>
In-Reply-To: <355066.rc1835796410@nixpkgs.nixlore.dev>
References: <355066@nixpkgs.nixlore.dev> <355066.rc1835796410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355066#discussion_r1835800191
X-GitHub-Login: boogiewoogit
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

I think that merits keeping the full version information in `$steamcompattool/version`, as I have only added the modification to it to preserve internal consistency.
