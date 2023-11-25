From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frankenphp: init at 1.0.0-rc3
Date: Sat, 25 Nov 2023 17:28:59 +0000
Message-ID: <268665.rc1405180771@nixpkgs.nixlore.dev>
In-Reply-To: <268665.rc1405165988@nixpkgs.nixlore.dev>
References: <268665@nixpkgs.nixlore.dev> <268665.rc1405165988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268665#discussion_r1405180771
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frankenphp/package.nix b/pkgs/by-name/fr/frankenphp/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  sourceRoot = "source/caddy";
> +
> +  # frankenphp requires C code that would be removed with `go mod tidy`
> +  # https://github.com/golang/go/issues/26366
> +  proxyVendor = true;
> +  vendorHash = "sha256-Lgj/pFtSQIgjrycajJ1zNY3ytvArmuk0E3IjsAzsNdM=";
> +
> +  buildInputs = [ phpUnwrapped pcre2 libargon2 libxml2 systemd ];

Fixed in https://github.com/NixOS/nixpkgs/pull/268665/commits/e2c0798e29262d2bb21d56af8e7002607d591790
