From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal: 4.4.2 -> 5
Date: Sat, 25 Nov 2023 17:38:51 +0000
Message-ID: <269852.rc1405183119@nixpkgs.nixlore.dev>
In-Reply-To: <269852.rc1405144409@nixpkgs.nixlore.dev>
References: <269852@nixpkgs.nixlore.dev> <269852.rc1405144409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269852#discussion_r1405183119
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/fractal/default.nix b/pkgs/applications/networking/instant-messengers/fractal/default.nix
> @@ -95,8 +81,8 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Matrix group messaging app";
>      homepage = "https://gitlab.gnome.org/GNOME/fractal";
> -    license = licenses.gpl3;
> -    maintainers = teams.gnome.members ++ (with maintainers; [ dtzWill ]);
> -    platforms = platforms.unix;
> +    license = licenses.gpl3Only;

Copy of the license text still needs to be provided with the software when redistributed but the headers (blurbs) are just informational – they need to be kept when present but are not really required to be present in the first place in my understanding. (Actually, as I understand it, the original developers would not need to provide the copy of the license, just the people redistributing the software, but developers usually include it to make redistribution easier.)

Some recent projects tend to omit the blurbs because they are super long and copying individual files into different projects is not really that common so people can just check out the root directory for license information.

If more precise tracking of copyright ownership outside of version control metadata, [REUSE specification](https://reuse.software/) can be used ([example](https://github.com/GNOME/gnome-shell-extensions/commit/b7f285d7331cbbf0d74090b2bacf729cb32b699d)).
