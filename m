From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pmdarima: fix build
Date: Sun, 29 Dec 2024 08:25:48 +0000
Message-ID: <365337.rc1899085492@nixpkgs.nixlore.dev>
In-Reply-To: <365337.rc1899083884@nixpkgs.nixlore.dev>
References: <365337@nixpkgs.nixlore.dev> <365337.rc1899083884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365337#discussion_r1899085492
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pmdarima/default.nix b/pkgs/development/python-modules/pmdarima/default.nix
> @@ -14,25 +14,45 @@
> [...]
>    };
>  
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "numpy==" "numpy>=" \
> +      --replace-fail "scipy==" "scipy>=" \
> +      --replace-fail "statsmodels==" "statsmodels>="
> +  '';

![image](https://github.com/user-attachments/assets/e023677b-cc85-482c-93bf-7a41d29099c8)

It won't work.

@GaetanLepage
