From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: 254.6 -> 255.2
Date: Wed, 27 Dec 2023 18:56:02 +0000
Message-ID: <265951.rc1437204676@nixpkgs.nixlore.dev>
In-Reply-To: <265951.rc1421781589@nixpkgs.nixlore.dev>
References: <265951@nixpkgs.nixlore.dev> <265951.rc1421781589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265951#discussion_r1437204676
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32265,6 +32269,15 @@ with pkgs;
> [...]
> +    # tests in qrencode. This also reduces the number of rebuilds for systemd.
> +    SDL2 = SDL2.override {
> +      udevSupport = false;
> +      dbusSupport = false;
> +      pipewireSupport = false;
> +      libdecorSupport = false;
> +      pulseaudioSupport = false;
> +    };

Good idea!
