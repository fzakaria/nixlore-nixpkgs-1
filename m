From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Wed, 27 Nov 2024 09:53:14 +0000
Message-ID: <350645.rc1860347070@nixpkgs.nixlore.dev>
In-Reply-To: <350645.patch.a0bc52cfa9ad@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev> <350645.patch.a0bc52cfa9ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#discussion_r1860347070
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdsadmin/package.nix b/pkgs/by-name/pd/pdsadmin/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  pname = "pdsadmin";
> +  inherit (pds) version src;
> +
> +  patches = [ ./pdsadmin-offline.patch ];
> +
> +  nativeBuildInputs = [
> +    bash
> +    makeWrapper

nit: Minor performance improvement

```suggestion
    makeBinaryWrapper
```
