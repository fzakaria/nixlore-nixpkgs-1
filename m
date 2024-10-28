From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-ls: init at 0.4.0
Date: Mon, 28 Oct 2024 01:25:18 +0000
Message-ID: <351508.rc1818263001@nixpkgs.nixlore.dev>
In-Reply-To: <351508.rc1817981484@nixpkgs.nixlore.dev>
References: <351508@nixpkgs.nixlore.dev> <351508.rc1817981484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351508#discussion_r1818263001
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-ls/package.nix b/pkgs/by-name/ri/rime-ls/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +let
> +  rimeDataDrv = symlinkJoin {
> +    name = "rime_ls-rime-data";
> +    paths = rimeDataPkgs;
> +  };
> +  librime' = librime.overrideAttrs (old: {
> +    postInstall = ''
> +      cp -r "${rimeDataDrv}/share/rime-data/." $out/share/rime-data

IMO, it is better to let users configure themselves, because fcitx5-rime and ibus-rime are wrap rime-data by their own instead of injecting into librime.
