From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bird-lg: disable frontend checks on darwin
Date: Sun, 01 Jun 2025 09:48:56 +0000
Message-ID: <408384.rc2118951330@nixpkgs.nixlore.dev>
In-Reply-To: <408384.patch.dda7ef90729c@nixpkgs.nixlore.dev>
References: <408384@nixpkgs.nixlore.dev> <408384.patch.dda7ef90729c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408384#discussion_r2118951330
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bird-lg/package.nix b/pkgs/by-name/bi/bird-lg/package.nix
> @@ -1,47 +1,50 @@
> [...]
> +      }
> +      // attrs
> +    );
>  
>    bird-lg-frontend = generic {
>      modRoot = "frontend";
>      vendorHash = "sha256-luJuIZ0xN8mdtWwTlfEDnAwMgt+Tzxlk2ZIDPIwHpcY=";
> +    doCheck = !stdenv.isDarwin;

```suggestion
    __darwinAllowLocalNetworking = true;
```
