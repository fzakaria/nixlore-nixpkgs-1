From: "UARTman" <UARTman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtkclipblock: init at 0.2.2
Date: Thu, 07 Dec 2023 19:17:39 +0000
Message-ID: <272092.rc1419497328@nixpkgs.nixlore.dev>
In-Reply-To: <272092.rc1418023744@nixpkgs.nixlore.dev>
References: <272092@nixpkgs.nixlore.dev> <272092.rc1418023744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272092#discussion_r1419497328
X-GitHub-Login: UARTman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gtkclipblock/default.nix b/pkgs/tools/misc/gtkclipblock/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pname = "gtkclipblock";
> +  version = "0.2.2";
> +
> +  src = source;
> +
> +  nativeBuildInputs = [ meson cmake ninja pkg-config ];
> +
> +  buildInputs = [ gtk2 gtk3 gtk4 ];

That's the options gtkclipblock gives, yes. The only way to support gtk3 and gtk4 without gtk2 is to edit `meson.build` and comment out a part of it. Which is rather hacky, but can be done if we'd rather not support gtk2 here.
