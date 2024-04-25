From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] insync 3.8.7.50516 -> 3.9.1.60010 | insync-emblem-icons: init at 3.8.7.50516 | insync-nautilus: fixes
Date: Thu, 25 Apr 2024 19:49:44 +0000
Message-ID: <305780.rc1580046609@nixpkgs.nixlore.dev>
In-Reply-To: <305780.patch.761e5a30e711@nixpkgs.nixlore.dev>
References: <305780@nixpkgs.nixlore.dev> <305780.patch.761e5a30e711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305780#discussion_r1580046609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/insync/package.nix b/pkgs/by-name/in/insync/package.nix
> @@ -7,38 +7,26 @@
> [...]
> -    ];
> -    hash = "sha256-uALaIxETEEkjDTx331uIsb4VswWk2K0dGuDMYH8v5U8=";
> -  });
> +  # Find a binary from https://www.insynchq.com/downloads/linux
> +  version = "3.9.0.60000";
> +  ubuntu-dist = "trixie_amd64";
>    insync-pkg = stdenvNoCC.mkDerivation {
>      name = "${pname}-pkg-${version}";

```suggestion
    pname = "${pname}-pkg";
    inherit version;
```
we should properly set pname+version
