From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: update the status of Intel Graphics
Date: Tue, 17 Dec 2024 07:56:22 +0000
Message-ID: <365448.rc1888050058@nixpkgs.nixlore.dev>
In-Reply-To: <365448.rc1886905581@nixpkgs.nixlore.dev>
References: <365448@nixpkgs.nixlore.dev> <365448.rc1886905581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365448#discussion_r1888050058
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -1020,26 +1020,10 @@ self: super:
> [...]
> -    meta = attrs.meta // {
> -      platforms = ["i686-linux" "x86_64-linux"];
> -    };
> -  });
> +  xf86videointel = throw ''
> +    xf86videointel has been removed as the package is unmaintained and the driver is no longer functional.
> +    Please remove "intel" from `services.xserver.videoDrivers` and switch to the "modesetting" driver.
> +  ''; # Added 2024-12-16;

I'd like to get this merged asap, so the release notes are updated. Properly removing all the other DDX will take more time.
