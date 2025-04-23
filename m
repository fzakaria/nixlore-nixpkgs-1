From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linien-gui: fix build
Date: Wed, 23 Apr 2025 11:51:03 +0000
Message-ID: <400799.rc2055878549@nixpkgs.nixlore.dev>
In-Reply-To: <400799.rc2055830061@nixpkgs.nixlore.dev>
References: <400799@nixpkgs.nixlore.dev> <400799.rc2055830061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400799#discussion_r2055878549
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linien-gui/package.nix b/pkgs/by-name/li/linien-gui/package.nix
> @@ -4,16 +4,24 @@
> [...]
> -  inherit (python3.pkgs.linien-common) src version;
> +  inherit (python.pkgs.linien-common) src version;
>  
>    sourceRoot = "${src.name}/linien-gui";
>  
> -  nativeBuildInputs =
> -    with python3.pkgs;
> +  build-system =

> Sorry, one more thing I overlooked. `wrapQtAppsHook` should be in `nativeBuildInputs`.

You are correct! Thanks.
