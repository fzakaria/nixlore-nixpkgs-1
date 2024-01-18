From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanata: add support for darwin platforms
Date: Thu, 18 Jan 2024 22:03:18 +0000
Message-ID: <281437.rc1458023659@nixpkgs.nixlore.dev>
In-Reply-To: <281437@nixpkgs.nixlore.dev>
References: <281437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281437#discussion_r1458023659
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1924,9 +1924,14 @@ with pkgs;
> [...]
> +    inherit (darwin.apple_sdk.frameworks) IOKit;
> +  };
>  
> -  kanata-with-cmd = kanata.override { withCmd = true; };
> +  kanata-with-cmd = kanata.override {
> +    withCmd = true;
> +    inherit (darwin.apple_sdk.frameworks) IOKit;
> +  };

This change is unnecessary and should be removed.
