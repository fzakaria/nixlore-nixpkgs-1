From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.home-assistant-chip-*: build from source
Date: Wed, 16 Oct 2024 19:12:13 +0000
Message-ID: <348149.rc1803661568@nixpkgs.nixlore.dev>
In-Reply-To: <348149.rc1802130242@nixpkgs.nixlore.dev>
References: <348149@nixpkgs.nixlore.dev> <348149.rc1802130242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348149#discussion_r1803661568
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zap-chip/package.nix b/pkgs/by-name/za/zap-chip/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  };
> +
> +  npmDepsHash = "sha256-ZFksGwKlXkz6XTs2QdalGB0hR16HfB69XQOFWI9X/KY=";
> +
> +  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
> +  env.CYPRESS_INSTALL_BINARY = "0";
> +
> +  patches = [

Yikes. I came to this conclusion as well after testing out the source changes. 

Could you add an explanatory comment that the version-stamp npm script will modify the version number in package.json, failing the build? And can you add a second comment for the .version.json handling that this file is required at runtime?
