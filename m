From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gnome-resources: init at 1.2.1
Date: Sat, 09 Dec 2023 08:03:38 +0000
Message-ID: <272993.rc1421355726@nixpkgs.nixlore.dev>
In-Reply-To: <272993.patch.99817acca6f9@nixpkgs.nixlore.dev>
References: <272993@nixpkgs.nixlore.dev> <272993.patch.99817acca6f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272993#discussion_r1421355726
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/gnome-resources/default.nix b/pkgs/tools/system/gnome-resources/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  };
> +
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = "${src}/Cargo.lock";
> +    outputHashes = {
> +      "plotters-cairo-0.4.0" = "sha256-m7ZT5F7WxjZSGQwuytqdMWUgYvcK2UCU/ntJGIJE+UA=";
> +    };
> +  };

```suggestion
  cargoDeps = rustPlatform.fetchCargoTarball {
    inherit src;
    hash = "sha256-SkCEA9CKqzy0wSIUj0DG6asIysD7G9i3nJ9jwhwAUqY=";
  };
```
