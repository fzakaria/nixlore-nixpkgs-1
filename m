From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Wed, 03 Jan 2024 13:20:56 +0000
Message-ID: <278454.rc1440445983@nixpkgs.nixlore.dev>
In-Reply-To: <278454.r1801983666@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.r1801983666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1440445983
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/mealie/default.nix b/pkgs/servers/web-apps/mealie/default.nix
> @@ -0,0 +1,123 @@
> +{ python310, python310Packages, fetchFromGitHub, mkYarnPackage, lib, ...}: let
> +  version = "v1.0.0-RC2";
> +  src = fetchFromGitHub {
> +    owner = "mealie-recipes";
> +    repo = "mealie";
> +    rev = version;
> +    sha256 = "sha256-/sht8s0Nap6TdYxAqamKj/HGGV21/8eYCuYzpWXRJCE=";
> +  };

```suggestion
  version = "1.0.0-RC2";
  
  src = fetchFromGitHub {
    owner = "mealie-recipes";
    repo = "mealie";
    rev = "v{version}";
    sha256 = "sha256-/sht8s0Nap6TdYxAqamKj/HGGV21/8eYCuYzpWXRJCE=";
  };
```
