From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elia: init at 1.10.0
Date: Fri, 06 Dec 2024 06:58:09 +0000
Message-ID: <357585.rc1872691469@nixpkgs.nixlore.dev>
In-Reply-To: <357585.rc1872255074@nixpkgs.nixlore.dev>
References: <357585@nixpkgs.nixlore.dev> <357585.rc1872255074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357585#discussion_r1872691469
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elia/package.nix b/pkgs/by-name/el/elia/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  version = "1.10.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "darrenburns";
> +    repo = "elia";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-FCdY2mS80ZQFLPlcJyT0CGP4dyo766CJUg+10MGFPeU=";

The build does not seem to work as intended with that hash. 
When you build with that hash, the sources fetched are those of `1.9.0` not `1.10.0`.
I do not seem to be getting errors when I build the package locally using the original hash, but any CI builds do.
