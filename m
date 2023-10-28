From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: use system compression programs
Date: Sat, 28 Oct 2023 13:02:17 +0000
Message-ID: <263848.rc1375251945@nixpkgs.nixlore.dev>
In-Reply-To: <263848.patch.7bdbfcf9df25@nixpkgs.nixlore.dev>
References: <263848@nixpkgs.nixlore.dev> <263848.patch.7bdbfcf9df25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263848#discussion_r1375251945
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/peazip/default.nix b/pkgs/tools/archivers/peazip/default.nix
> @@ -47,36 +53,39 @@ stdenv.mkDerivation rec {
> [...]
> +    install -D res/share/batch/freedesktop_integration/*.desktop -t $out/share/applications
> +    # Install desktop entries's icons
> +    mkdir -p $out/share/icons/hicolor/256x256/apps
> +    ln -s $out/share/peazip/icons/peazip.png -t $out/share/icons/hicolor/256x256/apps/
> +    mkdir $out/share/icons/hicolor/256x256/mimetypes
> +    ln -s $out/share/peazip/icons/peazip_{7z,zip,cd}.png $out/share/icons/hicolor/256x256/mimetypes/
> +    mkdir $out/share/icons/hicolor/256x256/actions
> +    ln -s $out/share/peazip/icons/peazip_{add,extract,convert}.png $out/share/icons/hicolor/256x256/actions/

This makes all the desktop entries have the their icons accessible.
