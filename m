From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: fix build against nix 2.24
Date: Wed, 13 Nov 2024 21:55:11 +0000
Message-ID: <355745.rc1841230412@nixpkgs.nixlore.dev>
In-Reply-To: <355745.rc1841225738@nixpkgs.nixlore.dev>
References: <355745@nixpkgs.nixlore.dev> <355745.rc1841225738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355745#discussion_r1841230412
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-option/src/meson.build b/pkgs/tools/nix/nixos-option/src/meson.build
> @@ -0,0 +1,32 @@
> [...]
> +
> +cc = meson.get_compiler('cpp')
> +
> +autotool_config = configuration_data()
> +# nix defines this with autotools
> +if cc.has_member('struct dirent', 'd_type', prefix: '#include <dirent.h>')
> +  autotool_config.set('HAVE_STRUCT_DIRENT_D_TYPE', 1)
> +endif

See https://github.com/NixOS/hydra/blob/f974891c76e295240017dd7f04d50ecb4b70284e/configure.ac#L56
