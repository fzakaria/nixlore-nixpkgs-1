From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htop: 3.3.0 -> 3.4.0
Date: Thu, 13 Mar 2025 07:55:41 +0000
Message-ID: <389164.rc1992964533@nixpkgs.nixlore.dev>
In-Reply-To: <389164.rc1992525881@nixpkgs.nixlore.dev>
References: <389164@nixpkgs.nixlore.dev> <389164.rc1992525881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389164#discussion_r1992964533
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/htop/default.nix b/pkgs/tools/system/htop/default.nix
> @@ -19,24 +18,27 @@ assert systemdSupport -> stdenv.hostPlatform.isLinux;
> [...]
> -      url = "https://github.com/htop-dev/htop/commit/0dac8e7d38ec3aeae901a987717b5177986197e4.patch";
> -      hash = "sha256-Er1d/yV1fioYfEmXNlLO5ayAyXkyy+IaGSx1KWXvlv0=";
> -    })
> -  ];
> +  # upstream removed pkg-config support and uses dlopen now
> +  postPatch =
> +    let
> +      libnlPath = lib.getLib libnl;

Thank you!
