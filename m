From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Thu, 23 Nov 2023 21:39:10 +0000
Message-ID: <268378.rc1403740654@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1403738817@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1403738817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1403740654
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +  executable = writers.writeDashBin "comfyui" ''
> +    cd $out && ${pythonEnv}/bin/python comfyui "$@"
> +  '';
> +
> +  customNodesCollection = (
> +    linkFarm "comfyui-custom-nodes" (builtins.map (pkg: { name = pkg.pname; path = pkg; }) customNodes)
> +  );
> +in stdenv.mkDerivation rec {

should/could idk
