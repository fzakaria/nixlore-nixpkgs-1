From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arouteserver: disable copyright year test
Date: Tue, 07 Jan 2025 13:27:15 +0000
Message-ID: <371416.rc1905454474@nixpkgs.nixlore.dev>
In-Reply-To: <371416.patch.81e43efe2804@nixpkgs.nixlore.dev>
References: <371416@nixpkgs.nixlore.dev> <371416.patch.81e43efe2804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371416#discussion_r1905454474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arouteserver/package.nix b/pkgs/by-name/ar/arouteserver/package.nix
> @@ -46,7 +46,12 @@ python3Packages.buildPythonPackage rec {
> [...]
>  
> -  pytestFlagsArray = [ "tests/static" ];
> +  pytestFlagsArray = [
> +    "tests/static"
> +    # disable copyright year check of files
> +    "-k"
> +    "'not current_year'"
> +  ];

```suggestion
  pytestFlagsArray = [ "tests/static" ];

  disabledTests = [
    # disable copyright year check of files
    "current_year"
  ];
```
