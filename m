From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lv2lint: fix build and update to libelf
Date: Sun, 03 Mar 2024 18:29:05 +0000
Message-ID: <292904.rc1510346338@nixpkgs.nixlore.dev>
In-Reply-To: <292904.rc1510340690@nixpkgs.nixlore.dev>
References: <292904@nixpkgs.nixlore.dev> <292904.rc1510340690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292904#discussion_r1510346338
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lv2lint/default.nix b/pkgs/applications/audio/lv2lint/default.nix
> @@ -1,23 +1,31 @@
> [...]
> -  src = fetchurl {
> -    url = "https://git.open-music-kontrollers.ch/lv2/${pname}/snapshot/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-sjgQVx8uGNPWcUwKzGUhChpfzXj/8D8cggVTpcHEXPQ=";
> +  src = fetchgit {
> +    url = "https://git.open-music-kontrollers.ch/~hp/lv2lint";
> +    rev = finalAttrs.version;
> +    hash = "sha256-NkzbKteLZ+P+Py+CMOYYipvu6psDslWnM1MAV1XB0TM=";
>    };

Can do; curious as to why a more specific (and therefore likely to break) source fetcher is preferred to a more general one like fetchgit.
