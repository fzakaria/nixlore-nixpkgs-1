From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appflowy: add desktop icon
Date: Tue, 19 Dec 2023 09:37:24 +0000
Message-ID: <275240.rc1431151327@nixpkgs.nixlore.dev>
In-Reply-To: <275240.patch.ba20f7d5876d@nixpkgs.nixlore.dev>
References: <275240@nixpkgs.nixlore.dev> <275240.patch.ba20f7d5876d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275240#discussion_r1431151327
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/appflowy/default.nix b/pkgs/applications/office/appflowy/default.nix
> @@ -47,6 +47,10 @@ stdenv.mkDerivation rec {
>      # Copy archive contents to the outpout directory
>      cp -r ./* $out/opt/
>  
> +    # Copy icon
> +    mkdir -p $out/share/icons
> +    cp data/flutter_assets/assets/images/flowy_logo.svg $out/share/icons/appflowy.svg
> +

you can replace these 2 lines with:
```
install -Dm444 data/flutter_assets/assets/images/flowy_logo.svg $out/share/icons/appflowy.svg
```
