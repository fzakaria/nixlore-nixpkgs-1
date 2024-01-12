From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfirePlugins.windecor: init at 0.8.0
Date: Fri, 12 Jan 2024 15:11:39 +0000
Message-ID: <276334.rc1450584577@nixpkgs.nixlore.dev>
In-Reply-To: <276334.rc1446643827@nixpkgs.nixlore.dev>
References: <276334@nixpkgs.nixlore.dev> <276334.rc1446643827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276334#discussion_r1450584577
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/windecor.nix b/pkgs/applications/window-managers/wayfire/windecor.nix
> @@ -0,0 +1,63 @@
> [...]
> +    repo = "windecor";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-v0kGT+KrtfFJ/hp1Dr8izKVj6UHhuW6udHFjWt1y9TY=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace meson.build \
> +      --replace "wayfire.get_variable( pkgconfig: 'metadatadir' )" "join_paths(get_option('prefix'), 'share/wayfire/metadata')"

No，`metadatadir` works fine in other distributions，wayfire plugins should be installed in a same directory，we must use [symlinkJoin](https://github.com/NixOS/nixpkgs/blob/a6b7e8804a3a1e48923bb565044e9bba1dec4eb6/pkgs/applications/window-managers/wayfire/wrapper.nix) in nix
