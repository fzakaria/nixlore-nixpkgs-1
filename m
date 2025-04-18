From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauon: 7.9.0 -> 8.0.0
Date: Fri, 18 Apr 2025 15:17:10 +0000
Message-ID: <396827.rc2050762124@nixpkgs.nixlore.dev>
In-Reply-To: <396827.patch.cc1870c7c126@nixpkgs.nixlore.dev>
References: <396827@nixpkgs.nixlore.dev> <396827.patch.cc1870c7c126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396827#discussion_r2050762124
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
> @@ -54,10 +54,14 @@ python3Packages.buildPythonApplication rec {
>        --replace-fail 'base_path = Path(pctl.install_directory).parent.parent / "build"' 'base_path = Path("${placeholder "out"}/${python3Packages.python.sitePackages}")'
>    '';
>  
> +  dontUsePythonRuntimeDepsCheck = true;

please add a comment about why this is here, so others know when it can be re-enabled
