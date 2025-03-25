From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nemo-preview: init at 6.4.0, xreader: enable introspection
Date: Tue, 25 Mar 2025 00:58:03 +0000
Message-ID: <391701.rc2011119650@nixpkgs.nixlore.dev>
In-Reply-To: <391701.rc2011086780@nixpkgs.nixlore.dev>
References: <391701@nixpkgs.nixlore.dev> <391701.rc2011086780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391701#discussion_r2011119650
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nemo-preview/package.nix b/pkgs/by-name/ne/nemo-preview/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    clutter-gst
> +    nemo
> +  ];
> +
> +  env = {
> +    PKG_CONFIG_LIBNEMO_EXTENSION_EXTENSIONDIR = "${placeholder "out"}/${nemo.extensiondir}";
> +    PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_GIRDIR = "${placeholder "out"}/share/gir-1.0";
> +    PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_TYPELIBDIR = "${placeholder "out"}/lib/girepository-1.0";

I did some searching and looks like part of this extensions is [bundled in nemo](https://github.com/linuxmint/nemo/blob/master/src/nemo-previewer.c), and another part is packaged here and is dbus activated. That will probably explain why not installing in a regular extensiondir will work.

That said, if things work fine without these variables I will prefer dropping them.
