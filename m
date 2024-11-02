From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perplexica: init at 1.9.3
Date: Sat, 02 Nov 2024 15:15:13 +0000
Message-ID: <332442.rc1826586314@nixpkgs.nixlore.dev>
In-Reply-To: <332442.patch.88d40d1d0b37@nixpkgs.nixlore.dev>
References: <332442@nixpkgs.nixlore.dev> <332442.patch.88d40d1d0b37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332442#discussion_r1826586314
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perplexica/package.nix b/pkgs/by-name/pe/perplexica/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    passthru
> +    ;
> +
> +  packageJSON = ./package.json;
> +  offlineCache = fetchYarnDeps {
> +    yarnLock = "${src}/yarn.lock";
> +    sha256 = pin.yarnSha256;
> +  };

Could this package use `yarnConfigHook` / `yarnInstallHook` instead?
