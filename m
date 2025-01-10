From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mldonkey: 3.1.7-2 -> 3.2.1
Date: Fri, 10 Jan 2025 22:01:01 +0000
Message-ID: <372745.rc1911512329@nixpkgs.nixlore.dev>
In-Reply-To: <372745.patch.c86350d9916d@nixpkgs.nixlore.dev>
References: <372745@nixpkgs.nixlore.dev> <372745.patch.c86350d9916d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372745#discussion_r1911512329
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/mldonkey/default.nix b/pkgs/applications/networking/p2p/mldonkey/default.nix
> @@ -2,52 +2,61 @@
> [...]
>    pname = "mldonkey";
> -  version = "3.1.7-2";
> +  version = "3.2.1";
>  
>    src = fetchurl {
>      url = "https://ygrek.org/p/release/mldonkey/mldonkey-${version}.tar.bz2";
> -    sha256 = "b926e7aa3de4b4525af73c88f1724d576b4add56ef070f025941dd51cb24a794";
> +    hash = "sha256-nAvjl6shkyVvUve6+vIQvynJO7R1i7GBj0YzdjuZa8c=";

```nix
  src = fetchFromGitHub {
    owner = "ygrek";
    repo = "mldonkey";
    tag = "release-${lib.replaceStrings ["."] ["-"] version}";
    hash = "sha256-Dbb7163CdqHY7/FJY2yWBFRudT+hTFT6fO4sFgt6C/A=";
  };
```

It could be built from the sources directly since we are forced to generate the Makefile anyway.
