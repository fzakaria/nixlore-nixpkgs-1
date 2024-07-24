From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sysdig: patch 'main.c' to fix build for 6.10-kernel, 0.38.0 -> 0.38.1
Date: Wed, 24 Jul 2024 10:21:36 +0000
Message-ID: <329418.rc1689528161@nixpkgs.nixlore.dev>
In-Reply-To: <329418.patch.5947fd237644@nixpkgs.nixlore.dev>
References: <329418@nixpkgs.nixlore.dev> <329418.patch.5947fd237644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329418#discussion_r1689528161
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sysdig/default.nix b/pkgs/os-specific/linux/sysdig/default.nix
> @@ -41,15 +42,21 @@ let
> [...]
>      owner = "falcosecurity";
>      repo = "libs";
>      rev = "7.2.0+driver";
>      hash = "sha256-FIlnJsNgofGo4HETEEpW28wpC3U9z5AZprwFR5AgFfA=";
>    };
>  
> -  version = "0.38.0";
> +  # "main.c" from master after (https://github.com/falcosecurity/libs/pull/1884)

```suggestion
  # "main.c" from master after (https://github.com/falcosecurity/libs/pull/1884)
  # Remove when an upstream release includes the driver update
```
