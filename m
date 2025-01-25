From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rastertoezpl: init at 1.1.12
Date: Sat, 25 Jan 2025 08:42:59 +0000
Message-ID: <376411.rc1929504079@nixpkgs.nixlore.dev>
In-Reply-To: <376411.patch.d65ff67488a7@nixpkgs.nixlore.dev>
References: <376411@nixpkgs.nixlore.dev> <376411.patch.d65ff67488a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376411#discussion_r1929504079
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rastertoezpl/package.nix b/pkgs/by-name/ra/rastertoezpl/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "CUPS driver for GODEX printers";
> +    homepage = "https://www.godexintl.com/downloads";
> +    license = lib.licenses.gpl2;
> +    maintainers = with lib.maintainers; [ stargate01 ];
> +  };

`meta.platforms` should be added, see https://github.com/NixOS/nixpkgs/blob/0aa475546ed21629c4f5bbf90e38c846a99ec9e9/doc/stdenv/meta.chapter.md#platforms-var-meta-platforms .  As the driver download page advertises the driver "for all linux systems", `lib.platforms.linux` would probably be the correct choice.
