From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] replace `libtiff_4_5` with `libtiff_and_tools`, update `hylafaxplus`
Date: Thu, 18 Apr 2024 16:38:35 +0000
Message-ID: <298561.rc1571073682@nixpkgs.nixlore.dev>
In-Reply-To: <298561.patch.87eabf9c4def@nixpkgs.nixlore.dev>
References: <298561@nixpkgs.nixlore.dev> <298561.patch.87eabf9c4def@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298561#discussion_r1571073682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23151,8 +23151,16 @@ with pkgs;
>  
>    libtifiles2 = callPackage ../development/libraries/libtifiles2 { };
>  
> -  libtiff = callPackage ../development/libraries/libtiff { };
> -  libtiff_4_5 = callPackage ../development/libraries/libtiff/4.5.nix { };
> +  inherit

Doing 3 callPackage calls and then inherit is a bit pointless. We can write those out straight away.
