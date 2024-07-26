From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: add rocm version
Date: Fri, 26 Jul 2024 21:43:31 +0000
Message-ID: <326273.rc1693630481@nixpkgs.nixlore.dev>
In-Reply-To: <326273.patch.954eaa9a7259@nixpkgs.nixlore.dev>
References: <326273@nixpkgs.nixlore.dev> <326273.patch.954eaa9a7259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326273#discussion_r1693630481
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26848,7 +26848,14 @@ with pkgs;
> [...]
> +  inherit ({
> +    btop = darwin.apple_sdk_11_0.callPackage ../tools/system/btop { };
> +    btop-rocm = callPackage ../tools/system/btop {
> +      rocmSupport = true;
> +    };
> +  })
> +  btop
> +  btop-rocm;

```suggestion
  btop = darwin.apple_sdk_11_0.callPackage ../tools/system/btop { };
  btop-rocm = btop.override { rocmSupport = true; };
```
