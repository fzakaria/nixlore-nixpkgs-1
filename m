From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] rPackages.arrow: fix build v14.0.0.2
Date: Sat, 02 Mar 2024 20:56:30 +0000
Message-ID: <292149.rc1510070087@nixpkgs.nixlore.dev>
In-Reply-To: <292149.r1912741153@nixpkgs.nixlore.dev>
References: <292149@nixpkgs.nixlore.dev> <292149.r1912741153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292149#discussion_r1510070087
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -309,7 +309,6 @@ let
>    };
>  
>    packagesWithNativeBuildInputs = {
> -    arrow = [ pkgs.pkg-config pkgs.arrow-cpp ];
>      adimpro = [ pkgs.imagemagick ];
>      animation = [ pkgs.which ];
>      audio = [ pkgs.portaudio ];

```suggestion
    arrow = with pkgs; [ pkg-config cmake  ] ++ lib.optionals stdenv.isDarwin [ intltool ];
    audio = [ pkgs.portaudio ];
```
