From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vep: init at 110
Date: Mon, 01 Jul 2024 03:28:57 +0000
Message-ID: <283317.rc1660410262@nixpkgs.nixlore.dev>
In-Reply-To: <283317.patch.f7dea4207ff0@nixpkgs.nixlore.dev>
References: <283317@nixpkgs.nixlore.dev> <283317.patch.f7dea4207ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283317#discussion_r1660410262
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vep/package.nix b/pkgs/by-name/ve/vep/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    # Copy modules directly
> +    stdenv.mkDerivation {
> +      inherit name version;
> +      # Not available through fetchFromGitHub
> +      src = fetchzip {
> +        inherit sha256 version;
> +        url = "https://github.com/Ensembl/${name}/archive/release/${version}.zip";
> +      };

```suggestion
      src = fetchFromGitHub {
        inherit sha256 version;
        owner = "Ensembl";
        repo = name;
        rev = "release/${version}";
      };
```
