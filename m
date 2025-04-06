From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.34.08 -> 6.36.00
Date: Sun, 06 Apr 2025 04:46:20 +0000
Message-ID: <390706.rc2030036535@nixpkgs.nixlore.dev>
In-Reply-To: <390706.patch.c805302ee10d@nixpkgs.nixlore.dev>
References: <390706@nixpkgs.nixlore.dev> <390706.patch.c805302ee10d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390706#discussion_r2030036535
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
> @@ -51,22 +51,23 @@
> [...]
>      tests = import ./tests { inherit callPackage; };
>    };
>  
> -  src = fetchurl {
> -    url = "https://root.cern.ch/download/root_v${version}.source.tar.gz";
> -    hash = "sha256-p5nWMtrlux7Ifq5uvARqEiaMaEnyqIN5IcEY/FG2z/M=";
> +  src = fetchgit {
> +    url = "https://github.com/root-project/root";

```suggestion
  src = fetchFromGitHub {
    owner = "root-project";
    repo = "root";
```
