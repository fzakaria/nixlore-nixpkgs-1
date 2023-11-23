From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Thu, 23 Nov 2023 21:33:15 +0000
Message-ID: <268378.rc1403738817@nixpkgs.nixlore.dev>
In-Reply-To: <268378.patch.82d76ad78c5f@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.patch.82d76ad78c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1403738817
X-GitHub-Login: Madouura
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

Like @SomeoneSerge suggested, we should use ``python311Packages.buildPythonApplication`` here.
I suggest looking at their edit of this derivation for further instruction.

- https://github.com/SomeoneSerge/pkgs/blob/f28af3c0d60500697a987794b2b1e64f70cfd3b7/python-packages/by-name/co/comfy-ui/package.nix#L55
- https://github.com/SomeoneSerge/pkgs/blob/f28af3c0d60500697a987794b2b1e64f70cfd3b7/python-packages/by-name/co/comfy-ui/pyproject.toml
