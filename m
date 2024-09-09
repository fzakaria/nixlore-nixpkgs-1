From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: package from source
Date: Mon, 09 Sep 2024 19:30:55 +0000
Message-ID: <340829.rc1750819703@nixpkgs.nixlore.dev>
In-Reply-To: <340829.patch.c718e0209958@nixpkgs.nixlore.dev>
References: <340829@nixpkgs.nixlore.dev> <340829.patch.c718e0209958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340829#discussion_r1750819703
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mullvad-vpn/default.nix b/pkgs/applications/networking/mullvad-vpn/default.nix
> @@ -1,145 +1,81 @@
> [...]
> -    xorg.libxshmfence
> -    nspr
> -    nss
> -    systemd
> -  ];
> +buildNpmPackage rec {
> +  pname = "mullvad-vpn";
> +  inherit (mullvad) src version;

```suggestion
  inherit (mullvad) src version meta;
```
Very optional: Inherit the `meta` attributes from the main package and use `//` set updates when needed.
