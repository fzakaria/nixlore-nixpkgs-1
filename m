From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-rime: allow empty `rimeDataPkgs`
Date: Tue, 12 Nov 2024 17:41:33 +0000
Message-ID: <354400.rc1838524733@nixpkgs.nixlore.dev>
In-Reply-To: <354400.rc1838461481@nixpkgs.nixlore.dev>
References: <354400@nixpkgs.nixlore.dev> <354400.rc1838461481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354400#discussion_r1838524733
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-rime.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-rime.nix
> @@ -42,6 +42,7 @@ stdenv.mkDerivation rec {
>    rimeDataDrv = symlinkJoin {
>      name = "fcitx5-rime-data";
>      paths = rimeDataPkgs;
> +    postBuild = "mkdir -p $out/share/rime-data";
>    };
>  
>    postInstall = ''

`$out/share/rime-data/fcitx5.yaml` is already there after buildPhase.
