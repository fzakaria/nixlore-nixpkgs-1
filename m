From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-music: init at 5.13.2
Date: Mon, 26 Aug 2024 09:04:28 +0000
Message-ID: <337425.rc1730940135@nixpkgs.nixlore.dev>
In-Reply-To: <337425.patch.549d87cb63a7@nixpkgs.nixlore.dev>
References: <337425@nixpkgs.nixlore.dev> <337425.patch.549d87cb63a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337425#discussion_r1730940135
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandex-music/package.nix b/pkgs/by-name/ya/yandex-music/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "cucumber-sp";
> +    repo = "yandex-music-linux";
> +    rev = "v${version}";
> +    hash = "sha256-yQX2GEulAQ02BndpwAAwGdTYtUlNXCgsCUdmXxPwtKU=";
> +  };
> +  version_info = builtins.fromJSON (builtins.readFile "${src}/utility/version_info.json");
> +in

Nit: these can be accessed through `finalAttrs` witout depending on let.
