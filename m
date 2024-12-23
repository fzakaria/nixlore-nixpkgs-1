From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navicat-premium: 17.1.6 -> 17.1.7
Date: Mon, 23 Dec 2024 02:35:11 +0000
Message-ID: <365747.rc1895173169@nixpkgs.nixlore.dev>
In-Reply-To: <365747.patch.05ea5502b5b7@nixpkgs.nixlore.dev>
References: <365747@nixpkgs.nixlore.dev> <365747.patch.05ea5502b5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365747#discussion_r1895173169
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navicat-premium/package.nix b/pkgs/by-name/na/navicat-premium/package.nix
> @@ -2,14 +2,25 @@
> [...]
> +        hash = "sha256-5dzZh06Ld8t4tgE3tWGPAaBuKcT9iSxi8KpSdO4Un64=";
> +      };
> +      aarch64-linux = fetchurl {
> +        url = "https://web.archive.org/web/20241217005701/https://dn.navicat.com/download/navicat17-premium-en-aarch64.AppImage";
> +        hash = "sha256-4NvjdNTo/WUlZIRAzA2D39NupqMjlCvjHSWk06spqRc=";
> +      };
> +    }
> +    .${stdenv.hostPlatform.system};

This is missing an ``or`` otherwise we get a syntax error on other platforms.
