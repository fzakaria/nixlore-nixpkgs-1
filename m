From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifm: init at 4.0.2
Date: Wed, 14 Aug 2024 05:46:13 +0000
Message-ID: <328205.rc1716340007@nixpkgs.nixlore.dev>
In-Reply-To: <328205.rc1715805980@nixpkgs.nixlore.dev>
References: <328205@nixpkgs.nixlore.dev> <328205.rc1715805980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328205#discussion_r1716340007
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ifm.nix b/nixos/modules/services/web-apps/ifm.nix
> @@ -0,0 +1,81 @@
> [...]
> +let
> +  cfg = config.services.ifm;
> +
> +  version = "4.0.2";
> +  src = pkgs.fetchurl {
> +    url = "https://github.com/misterunknown/ifm/releases/download/v${version}/cdn.ifm.php";
> +    hash = "sha256-37WbRM6D7JGmd//06zMhxMGIh8ioY8vRUmxX4OHgqBE=";
> +  };

I remarked on this issue above (https://github.com/NixOS/nixpkgs/pull/328205#pullrequestreview-2186639824) but concluded it would be fine for such a small package (which is basically just one `php` file). 
However I haven't considered the `meta` fields and automatic package updates by ryan. @litchipi maybe you could do a follow-up PR which separates the package `ifm` from the module `ifm`?
