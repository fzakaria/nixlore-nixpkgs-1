From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quantum-espresso: 7.2 -> 7.4
Date: Fri, 20 Dec 2024 15:22:59 +0000
Message-ID: <366821.rc1894068145@nixpkgs.nixlore.dev>
In-Reply-To: <366821.patch.baf9539e1722@nixpkgs.nixlore.dev>
References: <366821@nixpkgs.nixlore.dev> <366821.patch.baf9539e1722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366821#discussion_r1894068145
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/quantum-espresso/default.nix b/pkgs/applications/science/chemistry/quantum-espresso/default.nix
> @@ -42,18 +42,22 @@ let
> [...]
>    };
>  
>    # add git submodules manually and fix pkg-config file
>    prePatch = ''
> +
> +    #substituteInPlace cmake/FindLibxc.cmake \
> +    #  --replace libxc.a "libxc"
> +

Is this supposed to be commented out?
