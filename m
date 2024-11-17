From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth-bestsource: init at R6
Date: Sun, 17 Nov 2024 14:48:21 +0000
Message-ID: <331874.rc1845482613@nixpkgs.nixlore.dev>
In-Reply-To: <331874.patch.470c1addffba@nixpkgs.nixlore.dev>
References: <331874@nixpkgs.nixlore.dev> <331874.patch.470c1addffba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331874#discussion_r1845482613
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapoursynth-bestsource/package.nix b/pkgs/by-name/va/vapoursynth-bestsource/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace meson.build \
> +      --replace-fail "vapoursynth_dep.get_variable(pkgconfig: 'libdir')" "get_option('libdir')"
> +  '';
> +
> +  meta = {

This should have a `platforms` attribute limited to x86_64, as this is (according to ofborg) the only supported platform for vapoursynth.
