From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nik4: init at 1.8
Date: Thu, 16 Jan 2025 15:33:04 +0000
Message-ID: <366194.rc1918768190@nixpkgs.nixlore.dev>
In-Reply-To: <366194.patch.cc192b69143c@nixpkgs.nixlore.dev>
References: <366194@nixpkgs.nixlore.dev> <366194.patch.cc192b69143c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366194#discussion_r1918768190
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openstreetmap-carto/package.nix b/pkgs/by-name/op/openstreetmap-carto/package.nix
> @@ -0,0 +1,211 @@
> [...]
> +        "${noto-fonts}/share/fonts/noto"
> +        "${hanazono}/share/fonts/truetype"
> +      ];
> +    };
> +
> +    # The original get-fonts.sh is currently broken, see https://github.com/gravitystorm/openstreetmap-carto/issues/5013
> +    # This original script also does not aim to be reproducible. It does not do any commit pinning or checksumming.
> +    get-fonts = writeShellApplication {

We shouldn't need to copy them. If I understand correctly, create a store path with all the needed font with `symlinkJoin` like you did, then patching font.mss [here](https://github.com/gravitystorm/openstreetmap-carto/blob/master/style/fonts.mss#L53) to make it use it would be better (at least more aligned with what I've seen in nixpkgs).

In fact, the very principle of `get-fonts` is not really what we do with nix/nixos (because, as you said elsewhere, it is neither reproducible nor predictable).
