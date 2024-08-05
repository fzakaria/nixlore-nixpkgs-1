From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth-bestsource: init at R6
Date: Mon, 05 Aug 2024 09:49:59 +0000
Message-ID: <331874.rc1703857563@nixpkgs.nixlore.dev>
In-Reply-To: <331874.patch.470c1addffba@nixpkgs.nixlore.dev>
References: <331874@nixpkgs.nixlore.dev> <331874.patch.470c1addffba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331874#discussion_r1703857563
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapoursynth-bestsource/package.nix b/pkgs/by-name/va/vapoursynth-bestsource/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    vapoursynth
> +    ffmpeg
> +    xxHash
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace meson.build \
> +      --replace-fail "vapoursynth_dep.get_variable(pkgconfig: 'libdir')" "get_option('libdir')"

I personally like this approach a lot better than a patch.
