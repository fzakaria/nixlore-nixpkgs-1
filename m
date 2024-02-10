From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ysfx: init at 0-unstable-2022-07-31
Date: Sat, 10 Feb 2024 23:04:12 +0000
Message-ID: <287446.rc1485350582@nixpkgs.nixlore.dev>
In-Reply-To: <287446.rc1485222468@nixpkgs.nixlore.dev>
References: <287446@nixpkgs.nixlore.dev> <287446.rc1485222468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287446#discussion_r1485350582
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ys/ysfx/package.nix b/pkgs/by-name/ys/ysfx/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    rev = "e4a7765e598e9e54dc0f520b7e4416359bee80cc";
> +    hash = "sha256-rWabyCP47vd+EfibBWy6iQY/nFN/OXPNhkuOTSboJaU=";
> +  };
> +
> +  prePatch = ''
> +    rmdir thirdparty/dr_libs
> +    ln -s ${dr_libs} thirdparty/dr_libs
> +  '';

dr_libs increments its minor version numbers when it introduces API changes rather than bugfixes. ysfx fetches dr_libs with dr_flac 0.12.31, dr_mp3 0.6.31 and dr_wav 0.13.2, whereas the latest versions are 0.12.42, 0.6.38, and 0.13.15 respectively, so they should be compatible. dr_wav specifically has these changes since 0.13.2: https://github.com/mackron/dr_libs/blob/e4a7765e598e9e54dc0f520b7e4416359bee80cc/dr_wav.h#L8353-L8400 . The bugfixes seem important enough to warrant the update.
