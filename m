From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitesur-cursors: fix version, do small cleanup
Date: Mon, 06 May 2024 16:12:00 +0000
Message-ID: <309298.rc1591238398@nixpkgs.nixlore.dev>
In-Reply-To: <309298.rc1591169864@nixpkgs.nixlore.dev>
References: <309298@nixpkgs.nixlore.dev> <309298.rc1591169864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309298#discussion_r1591238398
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/whitesur-cursors/default.nix b/pkgs/data/icons/whitesur-cursors/default.nix
> @@ -1,22 +1,23 @@
> [...]
> -    sha256 = "sha256-CFse0XZzJu+PWDcqmvIXvue+3cKX47oavZU9HYRDAg0=";
> +    hash = "sha256-CFse0XZzJu+PWDcqmvIXvue+3cKX47oavZU9HYRDAg0=";
>    };
>  
>    installPhase = ''
>      runHook preInstall
> -    install -dm 755 $out/share/icons/WhiteSur-cursors
> +    mkdir -p $out/share/icons/WhiteSur-cursors

We may be more inclined to write `install` (instead of `mkdir` and `cp`) at present, although I may not be able to find the tracking issue now
