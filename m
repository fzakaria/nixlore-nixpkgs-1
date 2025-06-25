From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stormchecker: init at 1.10.0
Date: Wed, 25 Jun 2025 06:42:28 +0000
Message-ID: <419571.rc2165921638@nixpkgs.nixlore.dev>
In-Reply-To: <419571.r2956806192@nixpkgs.nixlore.dev>
References: <419571@nixpkgs.nixlore.dev> <419571.r2956806192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419571#discussion_r2165921638
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5167,6 +5167,21 @@ with pkgs;
> [...]
> +        repo = "eigen";
> +        rev = "bae907b8f6078b1df290729eef946360315bd312";
> +        sha256 = "sha256-hqrrBOZ1MxTMKyXyu5CxrZc8m/cisr+fJSEQwHWqQLA=";
> +      };
> +      patches = old.patches ++ [ ../by-name/st/stormchecker/eigen341alpha.patch ];
> +
> +    });
> +    carl-storm = callPackage ../by-name/st/stormchecker/carl.nix { inherit eigen; };

```suggestion
```
Better make them their own pkgs/by-name entries, `all-packages` isn't supposed to contain this kinda code
