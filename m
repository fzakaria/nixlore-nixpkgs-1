From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.opencv: fixed build
Date: Thu, 07 Mar 2024 14:34:31 +0000
Message-ID: <293081.rc1516257074@nixpkgs.nixlore.dev>
In-Reply-To: <293081.patch.e37e316bc22c@nixpkgs.nixlore.dev>
References: <293081@nixpkgs.nixlore.dev> <293081.patch.e37e316bc22c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293081#discussion_r1516257074
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -571,6 +572,7 @@ let
>      rsvg = [ pkgs.librsvg.dev ];
>      ssh = with pkgs; [ libssh ];
>      s2 = [ pkgs.openssl.dev ];
> +    opencv = [ pkgs.opencv pkgs.gtk2-x11.dev ];

```suggestion
    opencv = [ pkgs.opencv ];
```
gtk2 didn't help, so let's remove it. I think we can live with this error for now. I tried a few things, but didn't help either.
