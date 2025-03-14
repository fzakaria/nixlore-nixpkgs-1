From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.rtslib: 2.2.0 -> 2.2.2
Date: Fri, 14 Mar 2025 23:27:24 +0000
Message-ID: <389871.rc1996423882@nixpkgs.nixlore.dev>
In-Reply-To: <389871.rc1996377753@nixpkgs.nixlore.dev>
References: <389871@nixpkgs.nixlore.dev> <389871.rc1996377753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389871#discussion_r1996423882
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rtslib-fb/default.nix b/pkgs/development/python-modules/rtslib-fb/default.nix
> @@ -32,11 +36,20 @@ buildPythonPackage rec {
>      pygobject3
>    ];
>  
> -  meta = with lib; {
> +  postInstall = ''
> +    mkdir -p $out/bin
> +    cp scripts/targetctl $out/bin
> +  '';

I'm not sure there is...
What is sure is that `iscsi` is calling this executable: https://github.com/NixOS/nixpkgs/blob/29028bc44f4289a9d9e96bffa29947996d4c8b3d/nixos/modules/services/networking/iscsi/target.nix#L55-L56
