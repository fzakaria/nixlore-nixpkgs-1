From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebox: init at 0.13.0; nixos/homebox: init
Date: Wed, 26 Jun 2024 14:20:52 +0000
Message-ID: <320060.rc1654970248@nixpkgs.nixlore.dev>
In-Reply-To: <320060.patch.4be8e799dba7@nixpkgs.nixlore.dev>
References: <320060@nixpkgs.nixlore.dev> <320060.patch.4be8e799dba7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320060#discussion_r1654970248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homebox/package.nix b/pkgs/by-name/ho/homebox/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +      git log -1 --pretty=%cd --date=format:'%Y-%m-%dT%H:%M:%SZ' > "backend/SOURCE_DATE"
> +      rm -rf ".git"
> +    '';
> +  };
> +  unsupported = throw "Unsupported system ${stdenvNoCC.hostPlatform.system} for ${pname}";
> +
> +  frontend = stdenvNoCC.mkDerivation {
> +    pname = "${pname}-frontend";

```suggestion
    pname = "homebox-frontend";
```
substituting pname like this in every place is an anti pattern
